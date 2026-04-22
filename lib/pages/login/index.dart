import 'package:flutter/material.dart';

class LoginPege extends StatefulWidget {
  LoginPege({Key? key}) : super(key: key);

  @override
  _LoginPegeState createState() => _LoginPegeState();
}

class _LoginPegeState extends State<LoginPege> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('登录')),
      body: Center(child: Text('登录页面')),
    );
  }
}
