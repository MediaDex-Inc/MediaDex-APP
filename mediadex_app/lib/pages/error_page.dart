import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ErrorPage extends ConsumerWidget {
  const ErrorPage({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return MaterialApp(
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Oops, somethings goes wrong... $message',
                  style: TextStyle(
                    color: Colors.red,
                  ),
                ),
              ],
            )
          ),
        ),
      );
  }
}