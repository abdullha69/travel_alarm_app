import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../common_widgets/gradient_scaffold.dart';
import '../../../constants/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.selectedLocation});

  final String selectedLocation;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<_AlarmUiModel> _alarms = [
    _AlarmUiModel(time: '7:10 pm', date: DateTime(2025, 3, 21), enabled: true),
    _AlarmUiModel(time: '6:55 pm', date: DateTime(2025, 3, 21), enabled: false),
    _AlarmUiModel(time: '7:10 pm', date: DateTime(2025, 3, 21), enabled: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientScaffold(
        child: _FigmaFrame(
          child: Stack(
            children: [
              const Positioned(
                top: 78,
                left: 20,
                right: 20,
                child: Text(
                  'Selected Location',
                  style: TextStyle(
                    color: AppColors.titleWhite,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Positioned(
                top: 118,
                left: 20,
                right: 20,
                height: 54,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: Colors.white.withOpacity(0.08),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Icon(Icons.location_on_outlined,
                          color: Colors.white.withOpacity(0.55), size: 18),
                      const SizedBox(width: 10),
                      Text(
                        widget.selectedLocation.isEmpty
                            ? 'Add your location'
                            : widget.selectedLocation,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.45),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Positioned(
                top: 190,
                left: 20,
                right: 20,
                child: Text(
                  'Alarms',
                  style: TextStyle(
                    color: AppColors.titleWhite,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Positioned(
                top: 232,
                left: 20,
                right: 20,
                child: Column(
                  children: List.generate(_alarms.length, (i) {
                    final a = _alarms[i];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _AlarmRow(
                        timeText: a.time,
                        dateText: DateFormat('EEE d MMM yyyy').format(a.date),
                        enabled: a.enabled,
                        onToggle: (v) {
                          setState(() => _alarms[i] = a.copyWith(enabled: v));
                        },
                      ),
                    );
                  }),
                ),
              ),
              Positioned(
                right: 28,
                bottom: 86,
                width: 66,
                height: 66,
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.primaryPurple,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 30),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AlarmRow extends StatelessWidget {
  const _AlarmRow({
    required this.timeText,
    required this.dateText,
    required this.enabled,
    required this.onToggle,
  });

  final String timeText;
  final String dateText;
  final bool enabled;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.white.withOpacity(0.08),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Text(
            timeText,
            style: const TextStyle(
              color: AppColors.titleWhite,
              fontSize: 14.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            dateText,
            style: TextStyle(
              color: Colors.white.withOpacity(0.55),
              fontSize: 12.5,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(width: 10),
          Switch(
            value: enabled,
            onChanged: onToggle,
            activeColor: AppColors.primaryPurple,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: Colors.white24,
          ),
        ],
      ),
    );
  }
}

class _AlarmUiModel {
  final String time;
  final DateTime date;
  final bool enabled;

  const _AlarmUiModel({
    required this.time,
    required this.date,
    required this.enabled,
  });

  _AlarmUiModel copyWith({String? time, DateTime? date, bool? enabled}) {
    return _AlarmUiModel(
      time: time ?? this.time,
      date: date ?? this.date,
      enabled: enabled ?? this.enabled,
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
