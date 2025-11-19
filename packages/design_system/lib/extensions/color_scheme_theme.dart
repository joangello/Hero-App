// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// An extension on [ThemeData] that provides access to the DS color scheme.
///
/// This extension allows you to access the [DSColorScheme] associated with
/// the current [ThemeData]. If the [DSColorScheme] is not found, it will
/// return the current default color scheme using [DSColorScheme.current()].
extension DSColorSchemeThemeData on ThemeData {
  /// Returns the current ds color scheme for the [ThemeData].
  DSColorScheme get dsColorScheme {
    return extension<DSColorScheme>() ?? DSColorScheme.current();
  }
}
