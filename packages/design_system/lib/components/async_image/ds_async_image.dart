// Copyright (c) 2025, PinkTech
// https://pink-tech.io/

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../extensions/extensions.dart';

/// Represents the different states of the image loading process.
sealed class AsyncImagePhase {}

/// Represents the empty phase of the asynchronous image loading process.
///
/// This state indicates that no image has been loaded yet.
class AsyncImagePhaseEmpty extends AsyncImagePhase {}

/// Represents the failure phase of the asynchronous image loading process.
///
/// This state indicates that the image failed to load due to an error,
/// such as network issues or an invalid URL.
class AsyncImagePhaseFailure extends AsyncImagePhase {}

/// Represents the loading phase of the asynchronous image loading process.
///
/// This state indicates that the image is currently being fetched or processed.
class AsyncImagePhaseLoading extends AsyncImagePhase {}

/// {@template async_image_phase_success}
/// Represents the successful completion phase of the asynchronous image
/// loading process.
///
/// This state holds the [ImageProvider] that was successfully loaded.
/// {@endtemplate}
class AsyncImagePhaseSuccess extends AsyncImagePhase {
  //#region Initializer

  /// {@macro async_image_phase_success}
  AsyncImagePhaseSuccess(this.imageProvider);

  //#endregion

  /// The successfully loaded image provider.
  final ImageProvider imageProvider;
}

/// A function that builds a widget using a provided [ImageProvider].
///
/// Typically used in asynchronous image loading scenarios, such as when
/// displaying a placeholder while the image is loading or showing the
/// actual image once it's successfully retrieved.
///
/// This builder is called only when the image has been successfully loaded.
///
/// Example usage:
///
/// ```dart
/// AsyncImageContentBuilder builder = (image) => Image(image: image);
/// ```
typedef AsyncImageContentBuilder = Widget Function(ImageProvider);

/// A function signature that defines a builder for placeholder widgets
/// used while an image is being loaded or when no image is available.
///
/// This typedef is commonly used in custom image loading components to provide
/// a placeholder UI, such as a loading spinner or empty state, until the actual
/// image is ready to be displayed.
typedef AsyncImagePlaceholderBuilder = Widget Function();

/// {@template ds_async_image}
/// A widget that handles the asynchronous loading of an image from a remote
/// URL.
///
/// The [DSAsyncImage] simplifies handling different loading states such as
/// loading, failure, and success by delegating UI rendering through the
/// provided [content] builder.
///
/// You can also use the convenience factory constructor [DSAsyncImage.from]
/// to provide just a placeholder and image content callback without handling
/// the different phases explicitly.
/// {@endtemplate}
class DSAsyncImage extends StatelessWidget {
  //#region Initializer

  /// {@macro ds_async_image}
  const DSAsyncImage({required this.url, required this.content, super.key});

  /// {@macro ds_async_image}
  DSAsyncImage.from(
    this.url, {
    BoxFit? fit,
    AsyncImagePlaceholderBuilder? placeholder,
    AsyncImageContentBuilder? content,
    super.key,
  }) : content = ((phase) {
         switch (phase) {
           case AsyncImagePhaseLoading():
             return placeholder?.call() ?? const _ProgressIndicator();

           case AsyncImagePhaseSuccess(:final imageProvider):
             return content?.call(imageProvider) ??
                 Container(
                   decoration: BoxDecoration(
                     image: DecorationImage(
                       image: imageProvider,
                       fit: fit ?? BoxFit.cover,
                     ),
                   ),
                 );

           default:
             return const SizedBox.shrink();
         }
       });

  //#endregion

  /// A callback that takes the loaded image as an input, and returns the view
  /// to show.
  final Widget Function(AsyncImagePhase) content;

  /// The URL of the image to display.
  final Uri? url;

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    if (url == null) return content(AsyncImagePhaseEmpty());

    return CachedNetworkImage(
      imageUrl: url.toString(),
      errorWidget: (_, __, ___) {
        return content(AsyncImagePhaseFailure());
      },
      placeholder: (_, __) {
        return content(AsyncImagePhaseLoading());
      },
      imageBuilder: (_, imageProvider) {
        return content(AsyncImagePhaseSuccess(imageProvider));
      },
    );
  }

  //#endregion
}

class _ProgressIndicator extends StatelessWidget {
  //#region Initializer

  const _ProgressIndicator();

  //#endregion

  //#region Overriden methods

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: context.theme.sizeTheme.lg,
        width: context.theme.sizeTheme.lg,
        child: const CircularProgressIndicator(),
      ),
    );
  }

  //#endregion
}
