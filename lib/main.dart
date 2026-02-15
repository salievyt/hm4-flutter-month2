import 'package:flutter/material.dart';
import 'dart:io';

void main() {
  runApp(MaterialApp(home: Login(), debugShowCheckedModeBanner: false,));
}

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _EmailController = TextEditingController();
  final TextEditingController _PhoneController = TextEditingController();
  final TextEditingController _PasswordController = TextEditingController();
  final TextEditingController _ConfirmPasswordController = TextEditingController();
  String result = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(result, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black)),
            SizedBox(height: 46,),
            TextField(
              controller: _EmailController,
              decoration: InputDecoration(
                hintText: 'Email',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
            SizedBox(height: 12,),
            TextField(
              controller: _PhoneController,
              decoration: InputDecoration(
                hintText: 'Phone number',
                prefixIcon: Icon(Icons.call),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
            SizedBox(height: 12,),
            TextField(
              controller: _PasswordController,
              decoration: InputDecoration(
                hintText: 'Password',
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
            SizedBox(height: 12,),
            TextField(
              controller: _ConfirmPasswordController,
              decoration: InputDecoration(
                hintText: 'Confirm password',
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              )
            ),
            SizedBox(height: 62,),
            ElevatedButton(
                onPressed: (){
                  setState(() {
                    if (_EmailController.text.isEmpty || _PhoneController.text.isEmpty || _PasswordController.text.isEmpty){
                      result = "Заполните поля";
                    }else if(_EmailController.text.contains("@gmail.com") == false) {
                      result = "Введите корректный email";
                    }else if(_PhoneController.text.length < 13 || _PhoneController.text[0] != "+" || _PhoneController.text[1] != "9" || _PhoneController.text[2] != "9" || _PhoneController.text[3] != "6"){
                      result = "Введите корректный номер телефона";
                    }else if (_PasswordController.text != _ConfirmPasswordController.text){
                      result = "Пароли не совпадают";
                    }else if(_PasswordController.text.length < 6){
                      result = "Пароль должен содержать не менее 6 символов";
                    }else{
                      result = "Регистрация прошла успешно";
                    }
                  });
                },
                child: Text('Sign up', style: TextStyle(color: Colors.white),),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
                  ),
                  minimumSize: Size(double.infinity, 50)
                )
            )
          ],
        ),
      ),
    );
  }
}
