import 'package:e_commerce/views/home/bottomNavbar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _firebaseAuth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple,
      body: Padding(
        padding: EdgeInsets.all(15.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Login",
                style: TextStyle(fontSize: 35, color: Colors.white),
              ),
              SizedBox(height: 40),

              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16),

              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
              ),
              SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    String message = '';
                    if (_formKey.currentState!.validate()) {
                      try {
                        await _firebaseAuth.signInWithEmailAndPassword(
                          email: emailController.text,
                          password: passwordController.text,
                        );
                        Future.delayed(const Duration(seconds: 3), () {
                          print('success');
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const 
                              Bottomnavbar(),
                            ),
                          );
                          // Navigator.of(context, rootNavigator: true).push(
                          //   MaterialPageRoute(builder: (_) => const Feed()),
                          // );
                        });
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'INVALID_LOGIN_CREDENTIALS') {
                          message = 'Invalid login credentials.';
                        } else {
                          message = e.code;
                        }
                        // Fluttertoast.showToast(
                        //   msg: message,
                        //   toastLength: Toast.LENGTH_LONG,
                        //   gravity: ToastGravity.SNACKBAR,
                        //   backgroundColor: Colors.black54,
                        //   textColor: Colors.white,
                        //   fontSize: 14.0,
                        // );
                      }
                    }
                  },
                  child: Text("Sign Up"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
