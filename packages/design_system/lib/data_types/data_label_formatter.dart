// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:flutter/material.dart';

/// A function signature used to build or transform data into a specific
/// type for a [Widget].
typedef DataLabelFormatter<T> = Widget Function(T data);
