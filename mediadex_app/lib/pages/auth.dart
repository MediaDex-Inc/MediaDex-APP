import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediadex_app/features/Auth/auth_provider.dart';
import 'package:mediadex_app/features/Auth/auth_service.dart';
import 'package:mediadex_app/main.dart';
import 'package:mediadex_app/pages/error_page.dart';
import 'package:mediadex_app/pages/media_page.dart';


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
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 20,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                    child: 
                      Column(
                        spacing: 50,
                        children: [
                          TextFormField(
                            controller: email,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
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
                              border: OutlineInputBorder(),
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
                    onPressed: () async {
                      if(_key.currentState!.validate()) {
                          final auth = await authManager.connection(email.text, password.text, username.text);
                          if (auth != null) {
                              if (context.mounted) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => MediaPage(token: auth.accessToken)),
                              );
                            }
                          } else {
                            if (context.mounted) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => ErrorPage(message: 'Cant connect you !')),
                              );
                            }
                          }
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


                          // try {
                          //   final auth = await login(email.text, password.text, username.text);
                          //   Navigator.push(
                          //     context,
                          //     MaterialPageRoute(builder: (context) => MyHomePage(title: 'home from conenction')),
                          //   );
                          // } catch (e) {
                          //   Navigator.push(
                          //     context,
                          //     MaterialPageRoute(builder: (context) => MyHomePage(title: 'home from conenction')),
                          //   );
                          // }