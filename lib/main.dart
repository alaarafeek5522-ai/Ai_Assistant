import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(MaterialApp(
  home: const HomeScreen(),
  theme: ThemeData.dark(),
  debugShowCheckedModeBanner: false,
));
