import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../ui/core/themes/app_sizes.dart';

bool get isDesktop => const {
  TargetPlatform.windows,
  TargetPlatform.linux,
  TargetPlatform.macOS,
}.contains(defaultTargetPlatform);

extension ScreenSize on BuildContext {
  bool get isWide =>
      MediaQuery.sizeOf(this).width >= AppLayout.wideScreenMinWidth;
}
