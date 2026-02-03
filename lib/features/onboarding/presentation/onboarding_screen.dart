import 'dart:math';
import 'package:flutter/material.dart';
import '../../../common_widgets/gradient_scaffold.dart';
import '../../../constants/app_assets.dart';
import '../../../constants/app_colors.dart';
import '../../location/presentation/location_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  final List<_OnboardModel> _items = const [
    _OnboardModel(
      image: AppAssets.morning1,
      title: 'Discover the world, one\njourney at a time.',
      subtitle:
          'From hidden gems to iconic destinations, we make travel simple, inspiring, and unforgettable. Start your next adventure today.',
      imageAlignment: Alignment(0, -0.18),
    ),
    _OnboardModel(
      image: AppAssets.morning2,
      title: 'Explore new horizons,\none step at a time.',
      subtitle:
          'Every trip holds a story waiting to be lived. Let us guide you to experiences that inspire, connect, and last a lifetime.',
      imageAlignment: Alignment(0, -0.08),
    ),
    _OnboardModel(
      image: AppAssets.morning3,
      title: 'See the beauty, one\njourney at a time.',
      subtitle:
          'Travel made simple and exciting—discover places you’ll love and moments you’ll never forget.',
      imageAlignment: Alignment(0, -0.12),
    ),
  ];

  void _goLocation() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LocationScreen()),
    );
  }

  void _next() {
    if (_index < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOut,
      );
    } else {
      _goLocation();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientScaffold(
        child: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              itemCount: _items.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) {
                return _FigmaFrame(
                  child: _FigmaOnboardingLayout(
                    data: _items[i],
                    activeIndex: _index,
                    onNext: _next,
                    onSkip: _goLocation,
                  ),
                );
              },
            ),
          ],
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

class _FigmaOnboardingLayout extends StatelessWidget {
  const _FigmaOnboardingLayout({
    required this.data,
    required this.activeIndex,
    required this.onNext,
    required this.onSkip,
  });

  final _OnboardModel data;
  final int activeIndex;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          height: 429,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Image.asset(
              data.image,
              fit: BoxFit.cover,
              alignment: data.imageAlignment,
            ),
          ),
        ),
        Positioned(
          top: 22,
          right: 18,
          child: GestureDetector(
            onTap: onSkip,
            child: const SizedBox(
              height: 20,
              child: Text(
                'Skip',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 20,
          right: 20,
          top: 458,
          child: Text(
            data.title,
            style: const TextStyle(
              color: AppColors.titleWhite,
              fontSize: 28,
              height: 1.15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Positioned(
          left: 20,
          right: 20,
          top: 560,
          child: Text(
            data.subtitle,
            style: TextStyle(
              color: Colors.white.withOpacity(0.55),
              fontSize: 13,
              height: 1.45,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: 648,
          child: _Dots(activeIndex: activeIndex),
        ),
        Positioned(
          left: 20,
          right: 20,
          bottom: 52,
          height: 54,
          child: GestureDetector(
            onTap: onNext,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.primaryPurple,
                borderRadius: BorderRadius.circular(30),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Next',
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
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.activeIndex});

  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    Widget dot(bool active) {
      return Container(
        width: 6,
        height: 6,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: active ? AppColors.primaryPurple : Colors.white.withOpacity(0.22),
        ),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        dot(activeIndex == 0),
        dot(activeIndex == 1),
        dot(activeIndex == 2),
      ],
    );
  }
}

class _OnboardModel {
  final String image;
  final String title;
  final String subtitle;
  final Alignment imageAlignment;

  const _OnboardModel({
    required this.image,
    required this.title,
    required this.subtitle,
    this.imageAlignment = Alignment.center,
  });
}
