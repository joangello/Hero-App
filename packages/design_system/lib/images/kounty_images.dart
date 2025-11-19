// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../generated/assets.gen.dart';

/// Defines the images for the Kounty UI Kit.
abstract class KountyImages {
  /// Alert Image.
  static Image alert = Image.asset(
    Assets.images.alert.path,
    package: 'design_system',
  );
}
