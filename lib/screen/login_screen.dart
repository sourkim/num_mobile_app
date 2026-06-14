import 'dart:developer';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:num_lesson/screen/main_screen.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildBody());
  }

  Widget _buildBody() {
    final bg =
        "https://t3.ftcdn.net/jpg/04/33/72/40/360_F_433724006_Kv2UN9hyTvQRiU30z9tAXWJ3RoUz2WqC.jpg";
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        image: DecorationImage(image: NetworkImage(bg), fit: BoxFit.cover),
      ),
      child: _buildPanel(),
    );
  }

  final _formKey = GlobalKey<FormState>();
  Widget _buildPanel() {
    return Container(
      alignment: Alignment.center,
      constraints: BoxConstraints(maxWidth: 600),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildEmail(),
                SizedBox(height: 10),
                _buildPassword(),
                buildLoginButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  final emailCtr = TextEditingController();

  Widget _buildEmail() {
    return TextFormField(
      controller: emailCtr,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        prefixIcon: Icon(Icons.email),
        hintText: "Enter Email",
      ),
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.search,
      validator: (value) {
        if (value!.isEmpty) {
          return "Email cannot be blank";
        } else if (EmailValidator.validate(value) == false) {
          return "Email format is wrong";
        }
        return null;
      },
    );
  }

  final passwordCtr = TextEditingController();

  bool obsucreText = true;

  Widget _buildPassword() {
    return TextFormField(
      controller: passwordCtr,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        prefixIcon: Icon(Icons.visibility),
        hintText: "Enter Password",
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              obsucreText = !obsucreText;
            });
          },
          icon: Icon(obsucreText ? Icons.visibility : Icons.visibility_off),
        ),
      ),
      obscureText: obsucreText,
      textInputAction: TextInputAction.done,
      validator: (value) {
        if (value!.isEmpty) {
          return "Password cannot be blank";
        } else if (value.length < 6) {
          return "Password format is wrong";
        }
        return null;
      },
    );
  }

  Widget buildLoginButton() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: double.maxFinite,
        child: FilledButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              if (emailCtr.text.trim() == "sour@gmail.com" &&
                  passwordCtr.text.trim() == "123456")
                ;
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MainScreen()),
              );
            } else {
              _showMessage(context, "Login Failed");
            }
          },
          child: Text("Login"),
        ),
      ),
    );
  }

  _showMessage(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("text"),
        action: SnackBarAction(
          label: "DONE",
          onPressed: ScaffoldMessenger.of(context).hideCurrentSnackBar,
        ),
      ),
    );
  }
}
