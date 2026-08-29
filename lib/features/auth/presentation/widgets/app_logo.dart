import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../app/asset_paths.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.width = 115, this.height = 115});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      AssetPaths.logoSvg,
      width: width,
      height: height,
      fit: BoxFit.scaleDown,
    );
  }
}