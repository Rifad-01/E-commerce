 
 
//  String message = '';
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