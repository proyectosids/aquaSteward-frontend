import 'dart:convert';
import 'dart:ui';
import 'package:aqua_steward/core/theme/app_border.dart';
import 'package:aqua_steward/core/theme/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_location_marker/flutter_map_location_marker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

enum _MapStyle { auto, light, dark, satellite }

class MapDeposit extends StatefulWidget {
  final MapController mapController;
  final LatLng depositLocation;
  final String? depositName;
  final bool interactive;
  final VoidCallback? mapReady;
  final bool showUserLocation;

  const MapDeposit({
    super.key,
    required this.mapController,
    required this.depositLocation,
    this.depositName,
    this.interactive = true,
    this.mapReady,
    this.showUserLocation = true,
  });

  @override
  State<MapDeposit> createState() => _MapDepositState();
}

class _CachedRoute {
  final List<LatLng> points;
  final DateTime expiresAt;
  const _CachedRoute(this.points, this.expiresAt);
}

class _MapDepositState extends State<MapDeposit>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  static const _routeCacheTtl = Duration(minutes: 5);
  static final Map<String, _CachedRoute> _routeCache = {};

  _MapStyle _style = _MapStyle.auto;
  List<LatLng> _routePoints = const [];
  bool _loadingRoute = false;
  bool _mapReady = false;
  bool _hasLocationPermission = false;
  late final AnimationController _cameraAnim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );

  @override
  bool get wantKeepAlive => true;

  String get _cacheKey =>
      '${widget.depositLocation.latitude.toStringAsFixed(5)},${widget.depositLocation.longitude.toStringAsFixed(5)}';

  @override
  void initState() {
    super.initState();
    if (widget.showUserLocation) {
      final cached = _routeCache[_cacheKey];
      if (cached != null && DateTime.now().isBefore(cached.expiresAt)) {
        _routePoints = cached.points;
      }
      _initLocationAndRoute(hasCachedRoute: _routePoints.length >= 2);
    }
  }

  Future<void> _initLocationAndRoute({required bool hasCachedRoute}) async {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    final granted = permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
    if (!mounted || !granted) return;
    setState(() => _hasLocationPermission = true);
    if (widget.interactive && !hasCachedRoute) {
      await _loadRoute();
    }
  }

  @override
  void dispose() {
    _cameraAnim.dispose();
    super.dispose();
  }

  String _tileUrl() {
    return switch (_style) {
      _MapStyle.satellite =>
        'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}',
      _ => 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
    };
  }

  bool _isDarkTile(bool isDarkTheme) {
    return _style == _MapStyle.dark ||
        (_style == _MapStyle.auto && isDarkTheme);
  }

  String _styleLabel(BuildContext context, _MapStyle s) {
    final isEs = Localizations.localeOf(context).languageCode == 'es';
    return switch (s) {
      _MapStyle.auto => 'Auto',
      _MapStyle.light => isEs ? 'Claro' : 'Light',
      _MapStyle.dark => isEs ? 'Oscuro' : 'Dark',
      _MapStyle.satellite => isEs ? 'Satélite' : 'Satellite',
    };
  }

  Future<void> _loadRoute() async {
    setState(() => _loadingRoute = true);
    try {
      final pos = await Geolocator.getCurrentPosition();
      final origin = LatLng(pos.latitude, pos.longitude);
      final dest = widget.depositLocation;
      final url = Uri.parse(
        'https://router.project-osrm.org/route/v1/driving/'
        '${origin.longitude},${origin.latitude};'
        '${dest.longitude},${dest.latitude}?overview=full&geometries=geojson',
      );
      final res = await http.get(url).timeout(const Duration(seconds: 8));
      if (!mounted || res.statusCode != 200) return;

      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final routes = data['routes'] as List<dynamic>?;
      if (routes == null || routes.isEmpty) return;

      final route = routes.first as Map<String, dynamic>;
      final coords = route['geometry']['coordinates'] as List<dynamic>;
      final points = coords
          .map(
            (c) => LatLng((c[1] as num).toDouble(), (c[0] as num).toDouble()),
          )
          .toList();

      _routeCache[_cacheKey] = _CachedRoute(
        points,
        DateTime.now().add(_routeCacheTtl),
      );
      setState(() => _routePoints = points);

      if (_mapReady && points.length >= 2) {
        _animateCameraToBounds(points);
      }
    } catch (_) {
      // Sin GPS o red, no se muestra ruta ni métricas simuladas.
    } finally {
      if (mounted) setState(() => _loadingRoute = false);
    }
  }

  void _animateCameraToBounds(List<LatLng> points) {
    final startCamera = widget.mapController.camera;
    final target = CameraFit.coordinates(
      coordinates: points,
      padding: const EdgeInsets.all(48),
    ).fit(startCamera);

    final latTween = Tween<double>(
      begin: startCamera.center.latitude,
      end: target.center.latitude,
    );
    final lngTween = Tween<double>(
      begin: startCamera.center.longitude,
      end: target.center.longitude,
    );
    final zoomTween = Tween<double>(begin: startCamera.zoom, end: target.zoom);

    void listener() {
      final t = Curves.easeInOutCubic.transform(_cameraAnim.value);
      widget.mapController.move(
        LatLng(latTween.transform(t), lngTween.transform(t)),
        zoomTween.transform(t),
      );
    }

    _cameraAnim
      ..stop()
      ..removeListener(listener)
      ..addListener(listener)
      ..forward(from: 0);
  }

  Future<void> _openExternalNavigation() async {
    final d = widget.depositLocation;
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=${d.latitude},${d.longitude}',
    );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    return ClipRRect(
      borderRadius: AppBorder.all16,
      child: Stack(
        children: [
          FlutterMap(
            mapController: widget.mapController,
            options: MapOptions(
              initialCenter: widget.depositLocation,
              initialZoom: 15,
              minZoom: 3,
              maxZoom: 19,
              onMapReady: () {
                _mapReady = true;
                widget.mapReady?.call();
                if (_routePoints.length >= 2) {
                  _animateCameraToBounds(_routePoints);
                }
              },
              interactionOptions: InteractionOptions(
                flags: widget.interactive
                    ? InteractiveFlag.all
                    : InteractiveFlag.none,
              ),
            ),
            children: [
              TileLayer(
                urlTemplate: _tileUrl(),
                userAgentPackageName: 'com.aquasteward.app',
                tileBuilder: _isDarkTile(isDarkTheme)
                    ? darkModeTileBuilder
                    : null,
              ),
              if (_routePoints.length >= 2)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: _routePoints,
                      strokeWidth: 4.5,
                      color: AppColor.accent,
                      borderStrokeWidth: 1.5,
                      borderColor: AppColor.white,
                    ),
                  ],
                ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: widget.depositLocation,
                    width: 140,
                    height: 68,
                    alignment: Alignment.topCenter,
                    child: _DepositPin(depositName: widget.depositName),
                  ),
                ],
              ),
              if (widget.showUserLocation && _hasLocationPermission)
                const CurrentLocationLayer(
                  style: LocationMarkerStyle(
                    marker: DefaultLocationMarker(
                      child: Icon(
                        Icons.navigation,
                        size: 14,
                        color: Colors.white,
                      ),
                    ),
                    markerSize: Size(22, 22),
                    markerDirection: MarkerDirection.heading,
                  ),
                ),
            ],
          ),
          if (widget.interactive) ...[
            if (_loadingRoute)
              const Positioned(
                top: 10,
                left: 10,
                child: _MapGlassPill(
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                ),
              ),
            Positioned(
              top: 10,
              right: 10,
              child: _MapGlassPill(
                child: PopupMenuButton<_MapStyle>(
                  initialValue: _style,
                  onSelected: (next) => setState(() => _style = next),
                  itemBuilder: (ctx) => [
                    for (final s in _MapStyle.values)
                      PopupMenuItem(value: s, child: Text(_styleLabel(ctx, s))),
                  ],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.layers_outlined,
                          size: 16,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _styleLabel(context, _style),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 10,
              bottom: 10,
              child: _MapGlassPill(
                child: IconButton(
                  constraints: const BoxConstraints(
                    minWidth: 42,
                    minHeight: 42,
                  ),
                  padding: EdgeInsets.zero,
                  onPressed: _openExternalNavigation,
                  icon: const Icon(
                    Icons.directions_rounded,
                    size: 20,
                    color: AppColor.accent,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MapGlassPill extends StatelessWidget {
  final Widget child;
  const _MapGlassPill({required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppBorder.pill,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: AppColor.glassBlur,
          sigmaY: AppColor.glassBlur,
        ),
        child: DecoratedBox(
          decoration: AppColor.glassDecoration(
            context,
            borderRadius: AppBorder.pill,
          ),
          child: child,
        ),
      ),
    );
  }
}

class _DepositPin extends StatelessWidget {
  final String? depositName;

  const _DepositPin({this.depositName});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (depositName != null && depositName!.isNotEmpty)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            margin: const EdgeInsets.only(bottom: 3),
            decoration: const BoxDecoration(
              color: AppColor.primary,
              borderRadius: AppBorder.pill,
              boxShadow: [
                BoxShadow(
                  color: Colors.black38,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              depositName!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColor.primary, AppColor.accent],
            ),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2.5),
            boxShadow: const [
              BoxShadow(
                color: Colors.black38,
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: const Center(
            child: HugeIcon(
              icon: HugeIcons.strokeRoundedPolyTank,
              color: Colors.white,
              size: 18,
            ),
          ),
        ),
      ],
    );
  }
}

void centerOnDeposit(
  MapController mapController,
  LatLng location, {
  double zoom = 15,
}) {
  mapController.move(location, zoom);
}
