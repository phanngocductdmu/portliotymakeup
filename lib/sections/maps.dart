import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_animate/flutter_animate.dart';

class MapsScreen extends StatefulWidget {
  const MapsScreen({super.key});

  @override
  State<MapsScreen> createState() => _MapsScreenState();
}

class _MapsScreenState extends State<MapsScreen> {
  final MapController _mapController1 = MapController();
  final MapController _mapController2 = MapController();

  double _zoom1 = 17;
  double _zoom2 = 17;

  // 2 địa chỉ text
  final String address1 = "10.849302, 106.637587";
  final String address2 = "10.747029, 106.728675";

  /// Mở Google Maps theo tọa độ
  Future<void> _openGoogleMapsByLatLng(double lat, double lng) async {
    final url = Uri.parse("https://www.google.com/maps/search/?api=1&query=$lat,$lng");
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw "Không mở được Google Maps với tọa độ: $lat, $lng";
    }
  }

  /// Widget hiển thị 1 map
  Widget buildMap({
    required MapController controller,
    required double zoom,
    required LatLng center,
    required Color color,
    required String heroIn,
    required String heroOut,
    required String heroFocus,
    required String heroGg,
    required String address,
    required String title,
    required ValueChanged<double> onZoomChanged,
  }) {
    return AspectRatio(
      aspectRatio: 1,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            children: [
              FlutterMap(
                mapController: controller,
                options: MapOptions(
                  initialCenter: center,
                  initialZoom: zoom,
                ),
                children: [
                  // OSM Tile
                  TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.app',
                  ),
                  // Marker
                  MarkerLayer(
                    markers: [
                      Marker(
                        width: 40,
                        height: 40,
                        point: center,
                        child: Icon(
                          Icons.location_on,
                          color: color,
                          size: 36,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              // Text hiển thị tên map
              Positioned(
                left: 10,
                top: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              // Các nút zoom, focus, google maps
              Positioned(
                right: 10,
                top: 10,
                child: Column(
                  children: [
                    FloatingActionButton(
                      heroTag: heroIn,
                      mini: true,
                      onPressed: () {
                        final newZoom = zoom + 1;
                        onZoomChanged(newZoom);
                        controller.move(controller.camera.center, newZoom);
                        setState(() {});
                      },
                      child: const Icon(Icons.add),
                    ),
                    const SizedBox(height: 8),
                    FloatingActionButton(
                      heroTag: heroOut,
                      mini: true,
                      onPressed: () {
                        final newZoom = zoom - 1;
                        onZoomChanged(newZoom);
                        controller.move(controller.camera.center, newZoom);
                        setState(() {});
                      },
                      child: const Icon(Icons.remove),
                    ),
                    const SizedBox(height: 8),
                    FloatingActionButton(
                      heroTag: heroFocus,
                      mini: true,
                      onPressed: () {
                        controller.move(center, 17);
                        onZoomChanged(17);
                        setState(() {});
                      },
                      child: const Icon(Icons.my_location),
                    ),
                    const SizedBox(height: 8),
                    FloatingActionButton(
                      heroTag: heroGg,
                      mini: true,
                      onPressed: () =>
                          _openGoogleMapsByLatLng(center.latitude, center.longitude),
                      child: const Icon(Icons.map),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

    final LatLng pos1 = const LatLng(10.849302, 106.637581); // Quận 12
    final LatLng pos2 = const LatLng(10.747024, 106.728676); // Quận 7

    return Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.brush, color: Colors.white, size: 28),
              const SizedBox(width: 8),
              Text(
                "Maps",
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ).animate().fadeIn(duration: 800.ms).slideX(begin: -0.2),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 3,
            width: 100,
            color: Colors.white,
          ).animate().fadeIn(duration: 1.seconds).slideX(begin: -0.3),
          const SizedBox(height: 24),
          isPortrait
              ? Column(
            children: [
              buildMap(
                controller: _mapController1,
                zoom: _zoom1,
                center: pos1,
                color: Colors.red,
                heroIn: "zoom_in1",
                heroOut: "zoom_out1",
                heroFocus: "focus1",
                heroGg: "gg1",
                address: address1,
                title: "Quận 12",
                onZoomChanged: (z) => _zoom1 = z,
              ),
              buildMap(
                controller: _mapController2,
                zoom: _zoom2,
                center: pos2,
                color: Colors.blue,
                heroIn: "zoom_in2",
                heroOut: "zoom_out2",
                heroFocus: "focus2",
                heroGg: "gg2",
                address: address2,
                title: "Quận 7",
                onZoomChanged: (z) => _zoom2 = z,
              ),
            ],
          )
              : Row(
            children: [
              Expanded(
                child: buildMap(
                  controller: _mapController1,
                  zoom: _zoom1,
                  center: pos1,
                  color: Colors.red,
                  heroIn: "zoom_in1",
                  heroOut: "zoom_out1",
                  heroFocus: "focus1",
                  heroGg: "gg1",
                  address: address1,
                  title: "Quận 12",
                  onZoomChanged: (z) => _zoom1 = z,
                ),
              ),
              Expanded(
                child: buildMap(
                  controller: _mapController2,
                  zoom: _zoom2,
                  center: pos2,
                  color: Colors.blue,
                  heroIn: "zoom_in2",
                  heroOut: "zoom_out2",
                  heroFocus: "focus2",
                  heroGg: "gg2",
                  address: address2,
                  title: "Quận 7",
                  onZoomChanged: (z) => _zoom2 = z,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
