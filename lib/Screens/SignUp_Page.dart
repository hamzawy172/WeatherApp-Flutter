import 'package:auth/Models/Auth_Model.dart';
import 'package:auth/Providers/Auth_Provider.dart';
import 'package:auth/Screens/LogIn_Page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    var providerObject = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Signup",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
      ),
      body: Center(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              SizedBox(height: 40),
              Text(
                "Signup",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: nameController,
                obscureText: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Fill data";
                  }
                },
                decoration: InputDecoration(
                  label: Text("name"),
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              //emaill
              SizedBox(height: 30),
              TextFormField(
                controller: emailController,
                obscureText: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Fill data";
                  }
                },
                decoration: InputDecoration(
                  label: Text("email"),
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: phoneController,
                obscureText: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Fill data";
                  }
                },
                decoration: InputDecoration(
                  label: Text("phone"),
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: passwordController,
                obscureText: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Fill data";
                  }
                },
                decoration: InputDecoration(
                  label: Text("password"),
                  prefixIcon: Icon(Icons.password),
                  suffixIcon: Icon(Icons.visibility_off),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                ),
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    await providerObject.registerProvider(
                      Name: nameController.text,
                      Email: emailController.text,
                      PAssword: passwordController.text,
                      Phone: phoneController.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.lightGreen,
                        content: Text(providerObject.authModel?.message ?? ""),
                      ),
                    );
                    if (providerObject.authModel!.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    }
                  }
                },
                child: Text("SignUp", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
