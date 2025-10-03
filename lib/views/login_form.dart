import 'package:flutter/material.dart';
import 'package:text_form/widgets/custom_appbar.dart';
import '../widgets/drawer_menu.dart';
import '../widgets/email_field.dart';
import '../widgets/password_field.dart';
import '../widgets/submit_button.dart';

class MyCustomForm extends StatefulWidget {
  const MyCustomForm({super.key});

  @override
  MyCustomFormState createState() => MyCustomFormState();
}

class MyCustomFormState extends State<MyCustomForm> {
  final _formKey = GlobalKey<FormState>();
  bool _passwordVisible = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: buildCustomAppBar(),
        drawer: const DrawerMenu(),
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 30),
                Image.asset(
                  'assets/images/university.png',
                  height: 250,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 40),
                EmailField(),
                PasswordField(
                  passwordVisible: _passwordVisible,
                  onToggle: () => setState(
                    () {
                      _passwordVisible = !_passwordVisible;
                    },
                  ),
                ),
                SubmitButton(formKey: _formKey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
