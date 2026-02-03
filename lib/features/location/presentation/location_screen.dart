import 'dart:math';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import '../../../common_widgets/gradient_scaffold.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../../helpers/location_helper.dart';
import '../../home/presentation/home_screen.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  bool _loading = false;
  String _selectedLocation = 'Add your location';

  Future<void> _useCurrentLocation() async {
    setState(() => _loading = true);

    final enabled = await LocationHelper.isServiceEnabled();
    if (!enabled) {
      setState(() => _loading = false);
      return;
    }

    var permission = await LocationHelper.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await LocationHelper.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      setState(() => _loading = false);
      return;
    }

    try {
      final pos = await LocationHelper.getCurrentPosition();
      final placemarks =
          await placemarkFromCoordinates(pos.latitude, pos.longitude);

      String label =
          '${pos.latitude.toStringAsFixed(4)}, ${pos.longitude.toStringAsFixed(4)}';
      if (placemarks.isNotEmpty) {
        final p = placemarks.first;
        final city = (p.locality ?? '').trim();
        final country = (p.country ?? '').trim();
        final combined = [city, country].where((e) => e.isNotEmpty).join(', ');
        if (combined.isNotEmpty) label = combined;
      }

      setState(() {
        _selectedLocation = label;
        _loading = false;
      });
    } catch (_) {
      setState(() => _loading = false);
    }
  }

  void _goHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => HomeScreen(selectedLocation: _selectedLocation),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientScaffold(
        child: _FigmaFrame(
          child: Stack(
            children: [
              const Positioned(
                top: 110,
                left: 20,
                right: 20,
                child: Text(
                  'Welcome! Your Smart\nTravel Alarm',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.titleWhite,
                    fontSize: 26,
                    height: 1.15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Positioned(
                top: 185,
                left: 20,
                right: 20,
                child: Text(
                  'Stay on schedule and enjoy every\nmoment of your journey.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.subTitleWhite,
                    fontSize: 13.5,
                    height: 1.35,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Positioned(
                top: 260,
                left: 28,
                right: 28,
                height: 215,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    AppAssets.locationImg,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                left: 24,
                right: 24,
                bottom: 170,
                height: 54,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: AppColors.stroke),
                    color: Colors.white.withOpacity(0.04),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(30),
                      onTap: _loading ? null : _useCurrentLocation,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            AppAssets.locationIcon,
                            width: 18,
                            height: 18,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            _loading ? 'Loading...' : 'Use Current Location',
                            style: const TextStyle(
                              color: AppColors.titleWhite,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 24,
                right: 24,
                bottom: 100,
                height: 54,
                child: GestureDetector(
                  onTap: _goHome,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primaryPurple,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'Home',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FigmaFrame extends StatelessWidget {
  const _FigmaFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, c) {
        final w = c.maxWidth;
        final h = c.maxHeight;

        const designW = 360.0;
        const designH = 800.0;

        final scale = min(w / designW, h / designH);

        return Center(
          child: SizedBox(
            width: designW * scale,
            height: designH * scale,
            child: FittedBox(
              fit: BoxFit.contain,
              alignment: Alignment.center,
              child: SizedBox(
                width: designW,
                height: designH,
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}
