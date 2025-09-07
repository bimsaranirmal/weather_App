import 'package:flutter/material.dart';
import 'package:weather/models/weather_model.dart';

import 'dart:ffi';

import 'package:weather/services/weather_services.dart';
import 'package:weather/widgets/weather_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherServices _weatherServices = WeatherServices();

  final TextEditingController _controller = TextEditingController();

  bool _isLoading = false;

  Weather? _weather;
   
  void _getWeather() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final weather = await _weatherServices.featchWeather(cityName: _controller.text);
      setState(() {
        _weather = weather;
        _isLoading = false;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching data'),)
      );
    } 
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: _weather != null && _weather!.description.toLowerCase().contains('rain')
          ? const LinearGradient(
            colors: [Colors.grey, Colors.blueGrey],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter
          )
          : _weather != null && _weather!.description.toLowerCase().contains('sun')
          ? const LinearGradient(
            colors: [Colors.orangeAccent, Colors.blueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter
          )
          : const LinearGradient(
            colors: [Colors.grey, Colors.lightBlueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter
          )
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                SizedBox(height: 25,),

                const Text(
                  'Weather App',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),
                ),

                SizedBox(height: 25,),
                TextField(
                  controller: _controller,
                  style: const TextStyle(color: Color.fromARGB(255, 58, 57, 57)),
                  decoration: InputDecoration(
                    hintText: "Enter your City Name",
                    hintStyle: const TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor:const Color.fromARGB(110, 255, 255, 255),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(30)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(30),
                    )
                  ),
                ),

                const SizedBox(height: 25,),

                ElevatedButton(
                  onPressed: _getWeather,
                  child: Text(
                    'Get Weather',
                    style: TextStyle(fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(209, 125, 155, 170),
                    foregroundColor: const Color.fromARGB(255, 25, 66, 99),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)
                    )
                  ),
                ),
                if (_isLoading)
                Padding(padding: EdgeInsets.all(20) , child: CircularProgressIndicator(color: Colors.white),),

                if (_weather != null)
                
                WeatherCard(weather: _weather!)
              ],
            ),
          ),
        ),
      ),
    );
  }
}