import 'package:flutter/material.dart';

extension NumSpacing on num {
  // SizedBox shortcuts
  SizedBox get h => SizedBox(height: toDouble());
  SizedBox get w => SizedBox(width:  toDouble());

  // EdgeInsets shortcuts
  EdgeInsets get all      => EdgeInsets.all(toDouble());
  EdgeInsets get hPadding => EdgeInsets.symmetric(horizontal: toDouble());
  EdgeInsets get vPadding => EdgeInsets.symmetric(vertical: toDouble());

  // Border Radius
  BorderRadius get radius => BorderRadius.circular(toDouble());
}

extension WidgetSpacing on Widget {
  // Padding shortcuts
  Widget padAll(double v)      => Padding(padding: EdgeInsets.all(v), child: this);
  Widget padH(double v)        => Padding(padding: EdgeInsets.symmetric(horizontal: v), child: this);
  Widget padV(double v)        => Padding(padding: EdgeInsets.symmetric(vertical: v), child: this);
  Widget padOnly({
    double top = 0, double bottom = 0,
    double left = 0, double right = 0,
  }) => Padding(
    padding: EdgeInsets.only(top: top, bottom: bottom, left: left, right: right),
    child: this,
  );

  // Alignment
  Widget get center      => Center(child: this);
  Widget get centerLeft  => Align(alignment: Alignment.centerLeft,  child: this);
  Widget get centerRight => Align(alignment: Alignment.centerRight, child: this);

  // Expanded / Flexible
  Widget get expanded   => Expanded(child: this);
  Widget flexible([int flex = 1]) => Flexible(flex: flex, child: this);
}
