import 'dart:async';
import 'package:flutter/services.dart';
import 'dart:ui' as ui;

class MockAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    if (key == 'assets/images/sunrise_apartments.png' ||
        key == 'assets/images/shiv_residency.png') {
      // Return a dummy image for the problematic assets
      return _loadDummyImage();
    }
    if (key == 'assets/images/house_icon.png') {
      // Return a dummy image instead of loading from disk
      return _loadDummyImage();
    }
    return rootBundle.load(key);
  }

  Future<ByteData> _loadDummyImage() async {
    final Completer<ui.Image> completer = Completer();
    ui.decodeImageFromList(Uint8List.fromList(<int>[
      137, 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0,
      1, 0, 0, 0, 1, 8, 6, 0, 0, 0, 31, 21, 196, 137, 0, 0, 0, 11, 73, 68,
      65, 84, 120, 156, 99, 96, 0, 0, 0, 5, 0, 1, 21, 4, 1, 25, 0, 0, 0,
      0, 73, 69, 78, 68, 174, 66, 96, 130
    ]), completer.complete);
    final ui.Image image = await completer.future;
    final ByteData? byteData =
        await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData!;
  }
}
