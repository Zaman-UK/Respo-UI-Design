import 'package:flutter/material.dart';
import 'package:record_digitization/view/screens/home_screen.dart';
import 'package:record_digitization/widgets/elevated_button_widget.dart';
import 'package:record_digitization/widgets/text_field_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formkey = GlobalKey<FormState>();
  String? email;
  String? password;
  bool isHidden = false;
  void toggelPassword() {
    setState(() {});
    isHidden = !isHidden;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.blue.shade900,
      appBar: AppBar(
        shadowColor: Colors.white12,
        elevation: 2,
        centerTitle: true,
        title: const Text(
          'Login',
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
        ),
        backgroundColor: Colors.blue.shade900,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formkey,
            child: Column(
              children: [
                const SizedBox(
                  height: 25,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'Assets/images/mlogo.png',
                      scale: 7,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 25,
                ),
                TextFieldWidget(
                  labelText: 'Email',
                  keyboardType: TextInputType.text,
                  obscureText: false,
                  maxLength: 13,
                  readOnly: false,
                  value: email,
                  onChanged: (String? value) {
                    email = value;
                  },
                  validate: (String? value) {
                    if (value != email || value!.isEmpty) {
                      return ('Please enter email');
                    } else {
                      return null;
                    }
                  },
                ),
                TextFieldWidget(
                  keyboardType: TextInputType.text,
                  labelText: 'password',
                  obscureText: isHidden,
                  suffixIcon: InkWell(
                    onTap: toggelPassword,
                    child: Icon(
                      isHidden ? Icons.visibility : Icons.visibility_off,
                      color: Colors.white,
                    ),
                  ),
                  maxLength: 8,
                  readOnly: false,
                  value: password,
                  onChanged: (String? value) {
                    password = value;
                  },
                  validate: (String? value) {
                    if (value!.isEmpty || value != 13) {
                      return 'Please enter a valid password';
                    } else {
                      return null;
                    }
                  },
                ),
                const SizedBox(
                  height: 5,
                ),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButtonWidget(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const HomeScreen()));
                        },
                        text: 'Login',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
