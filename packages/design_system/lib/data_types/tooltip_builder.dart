import 'package:flutter/material.dart';

/// A function signature used to build or transform data into a specific
/// type for a tooltip.
typedef TooltipBuilder<T> = Widget Function(T data, int index);
