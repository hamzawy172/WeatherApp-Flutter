import 'package:auth/Providers/Wheather_Provider.dart';
import 'package:auth/Screens/Details_Screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Wheather app",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: Consumer<WheatherProvider>(
        builder: (context, value, child) {
          final providerObject = value.wheatherModel;
          if (providerObject == null) {
            value.getwheaterprovider();
            return CircularProgressIndicator();
          } else {
            return ListView.builder(
              itemCount: providerObject.country.length,
              itemBuilder: (context, index) {
                final country = providerObject.country[index];
                return Card(
                  elevation: 5,
                  child: ListTile(
                    leading: Image.network(country["countryImageUrl"]),
                    title: Text(country["name"]),
                    subtitle: Text(country["tempreature"]),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsScreen(country: country),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
