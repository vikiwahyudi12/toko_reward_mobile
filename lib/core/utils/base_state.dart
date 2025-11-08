import 'package:flutter/material.dart';

abstract class BaseState<T extends StatefulWidget> extends State<T>
    with RouteAware
    implements BaseView {
  double widthLayer() {
    return MediaQuery.of(context).size.width;
  }

  double heightLayer() {
    return MediaQuery.of(context).size.height;
  }
}

abstract class BaseView {
  Widget bloc();

  Widget bodyView();

  Widget footerView();
}
