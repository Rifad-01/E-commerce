import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/core/constants/app_colors.dart';
import 'package:e_commerce/models/user_model.dart';
import 'package:e_commerce/services/firebase_services.dart';
import 'package:e_commerce/views/home/bottomNavbar.dart';
import 'package:e_commerce/views/home/home_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// class SignupView extends StatefulWidget {
//   const SignupView({super.key});

//   @override
//   State<SignupView> createState() => _SignupViewState();
// }

// class _SignupViewState extends State<SignupView> {
//   final _formKey = GlobalKey<FormState>();
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//   final _firebaseAuth = FirebaseAuth.instance;
//   final FirebaseUserService _userService = FirebaseUserService();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.purple,
//       body: Padding(
//         padding: EdgeInsets.all(15.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "SignUp",
//                 style: TextStyle(fontSize: 35, color: Colors.white),
//               ),
//               SizedBox(height: 40),

//               TextFormField(
//                 controller: emailController,
//                 decoration: InputDecoration(
//                   labelText: "Email",
//                   border: OutlineInputBorder(),
//                 ),
//                 keyboardType: TextInputType.emailAddress,
//               ),
//               SizedBox(height: 16),

//               TextFormField(
//                 controller: passwordController,
//                 decoration: InputDecoration(
//                   labelText: "Password",
//                   border: OutlineInputBorder(),
//                 ),
//                 obscureText: true,
//               ),
//               SizedBox(height: 24),

//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () async {
//                     String message = '';
//                     if (_formKey.currentState!.validate()) {
//                       try {
//                         await _firebaseAuth.createUserWithEmailAndPassword(
//                           email: emailController.text.trim(),
//                           password: passwordController.text.trim(),
//                         );
//                         await _userService.addUser(
//                           name: "rifad",
//                           email: emailController.text,
//                           phoneNumber: 1234567890,
//                         );
//                         Future.delayed(const Duration(seconds: 3), () {
//                           // Navigator.push(
//                           //   context,
//                           //   MaterialPageRoute(builder: (_) => HomePage()),
//                           // );
//                           Navigator.pushReplacement(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => const Bottomnavbar(),
//                             ),
//                           );
//                         });
//                       } on FirebaseAuthException catch (e) {
//                         if (e.code == 'weak-password') {
//                           message = 'The password provided is too weak.';
//                         } else if (e.code == 'email-already-in-use') {
//                           message =
//                               'An account already exists with that email.';
//                         }
//                       } catch (e) {
//                         print("e");
//                       }
//                     }
//                   },
//                   child: Text("Sign Up"),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final Color primaryColor = const Color(0xFF9C174D);

  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;

  // void _submitForm() {
  //   if (_formKey.currentState!.validate()) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         backgroundColor: primaryColor,
  //         content: const Text('Signup Successful!'),
  //       ),
  //     );
  //   }
  // }
  final _firebaseAuth = FirebaseAuth.instance;
    final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // final FirebaseUserService _userService = FirebaseUserService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appPink,
        title: Text(
          'Create Account',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.textLight,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                SizedBox(height: 20),
                Text(
                  'Sign up to CampusCart',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 40),

                // Name
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(color: AppColors.appPink),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    hintText: 'Full Name',
                    prefixIcon: Icon(Icons.person_outline, color: Colors.grey),
                  ),
                  style: TextStyle(color: AppColors.textDark),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),

                // Phone
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(color: AppColors.appPink),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    hintText: 'Phone Number',
                    prefixIcon: Icon(Icons.phone_outlined, color: Colors.grey),
                  ),
                  style: TextStyle(color: AppColors.textDark),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your phone number';
                    } else if (!RegExp(r'^\d{10}$').hasMatch(value)) {
                      return 'Enter a valid 10-digit phone number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),

                // Email
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(color: AppColors.appPink),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    hintText: 'Email Address',
                    prefixIcon: Icon(Icons.email_outlined, color: Colors.grey),
                  ),
                  style: TextStyle(color: AppColors.textDark),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your email';
                    } else if (!RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$',
                    ).hasMatch(value)) {
                      return 'Enter a valid email address';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),

                // Password
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(color: AppColors.appPink),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    hintText: 'Password',
                    prefixIcon: Icon(Icons.lock_outline, color: Colors.grey),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: Colors.white70,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                  style: TextStyle(color: AppColors.textDark),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a password';
                    } else if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 32),

                // Signup Button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    String message = '';
                    UserCredential currentUser;
                    if (_formKey.currentState!.validate()) {
                      try {
                        currentUser = await _firebaseAuth
                            .createUserWithEmailAndPassword(
                              email: _emailController.text.trim(),
                              password: _passwordController.text.trim(),
                            );

                        // await _userService.addUser(
                        //   name: _nameController.text,
                        //   email: _emailController.text,
                        //   phoneNumber: int.parse(_phoneController.text),
                        // );
                        User? user = currentUser.user;
                        final userModel = UserModel(
                          id: user!.uid,
                          name: _nameController.text.trim(),
                          email: _emailController.text.trim(),
                          phone: _phoneController.text.trim(),
                          profilePic: null,
                          gender: null,
                          dob: null,
                          isVerified: false,
                          createdAt: DateTime.now(),
                        );

                        await _firestore
                            .collection('users')
                            .doc(user.uid)
                            .set(userModel.toMap());
                        Future.delayed(Duration(seconds: 3), () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Bottomnavbar(),
                            ),
                          );
                        });
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'weak-password') {
                          message = 'The password provided is too weak.';
                        } else if (e.code == 'email-already-in-use') {
                          message =
                              'An account already exists with that email.';
                        }
                      } catch (e) {
                        print("e");
                      }
                    }
                  },
                  child: Text(
                    'Sign Up',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 24),
                // Spacer(),

                // Footer
                Center(
                  child: Text(
                    '© 2024 CampusCart. All rights reserved.',
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
