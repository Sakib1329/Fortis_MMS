import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Mixin that sets up all login-page animations.
mixin LoginAnimationMixin on GetxController,
    GetSingleTickerProviderStateMixin {
  late AnimationController animController;
  late Animation<double> logoScale, logoFade, logoTranslate, contentFade;
  late Animation<Offset> leftFieldSlide, rightFieldSlide, cardSlide;

  void initAnimations() {
    animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    );
    logoFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: animController,
        curve: const Interval(0, 0.3, curve: Curves.easeIn),
      ),
    );
    logoScale = Tween<double>(begin: 0.8, end: 1).animate(
      CurvedAnimation(
        parent: animController,
        curve: const Interval(0, 0.3, curve: Curves.easeOutBack),
      ),
    );
    logoTranslate = TweenSequence<double>([
      TweenSequenceItem(
        tween: ConstantTween<double>(0.25),
        weight: 45,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.25, end: 0).chain(
          CurveTween(curve: Curves.easeInOutCubic),
        ),
        weight: 55,
      ),
    ]).animate(
      CurvedAnimation(
        parent: animController,
        curve: const Interval(0, 0.75),
      ),
    );
    cardSlide = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: animController,
        curve: const Interval(0.7, 0.9, curve: Curves.easeOutCubic),
      ),
    );
    leftFieldSlide = Tween<Offset>(
      begin: const Offset(-2.5, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: animController,
        curve: const Interval(0.8, 1, curve: Curves.easeOutBack),
      ),
    );
    rightFieldSlide = Tween<Offset>(
      begin: const Offset(2.5, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: animController,
        curve: const Interval(0.85, 1, curve: Curves.easeOutBack),
      ),
    );
    contentFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: animController,
        curve: const Interval(0.8, 1, curve: Curves.easeIn),
      ),
    );
  }

  void disposeAnimations() => animController.dispose();
}
