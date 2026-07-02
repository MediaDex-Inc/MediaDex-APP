import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediadex_app/features/Auth/auth_provider.dart';
import 'package:mediadex_app/main.dart';


class AuthView extends ConsumerWidget {
  const AuthView({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {

  final email = TextEditingController();
  final username = TextEditingController();
  final password = TextEditingController();

  void dispose() {
    email.dispose();
    username.dispose();
    password.dispose();
  }

  var authManager = ref.read(authProvider.notifier);
  final _key = GlobalKey<FormState>();

    return MaterialApp(
        home: Scaffold(
          body: Center(
            child: Form(
              key: _key,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                    child: 
                      Column(
                        children: [
                          TextFormField(
                            controller: email,
                            decoration: const InputDecoration(
                              border: UnderlineInputBorder(),
                              labelText: 'Enter your email',
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a email';
                              }
                              return null;
                            }
                          ),
                          TextFormField(
                            controller: username,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a username';
                              }
                              return null;
                            },
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: 'Enter your username',
                            ),
                          ),
                          TextFormField(
                            controller: password,
                            decoration: const InputDecoration(
                              border: UnderlineInputBorder(),
                              labelText: 'Enter your password',
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a password';
                              }
                              return null;
                            }
                          ),
                        ],
                      ),
                  ),
                  TextButton(
                    onPressed: () {
                      if(_key.currentState!.validate()) {
                        final auth =  authManager.connection(email.text, password.text, username.text);
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => MyHomePage(title: 'home from conenction')),
                          );
                      }
                    },
                    child: Text("Connection"),
                  ),
                ],
              )
            )
          ),
        ),
      );
  }
}