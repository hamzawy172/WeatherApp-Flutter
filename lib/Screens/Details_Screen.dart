import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final Map<String, dynamic> country;
  DetailsScreen({required this.country, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          country["name"],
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
        child: Padding(
          padding: const EdgeInsets.all(20.0),

          child: Container(
            width: double.infinity,
            child: Card(
              elevation: 40,
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(country["weatherImageUrl"]),
                    radius: 50,
                  ),
                  SizedBox(height: 25),
                  Text("Wheather : ${country["weatherCondition"]}"),
                  SizedBox(height: 25),
                  Text("temp : ${country["tempreature"]} C"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
