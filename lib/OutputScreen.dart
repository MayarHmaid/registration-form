import 'package:flutter/material.dart';

class OutputScreen extends StatelessWidget {
  final String? username;
  final String? password;
  final String? email;
  final bool? rememberMe;
  final String? gender;
  final String? country;
  final double? age;
  final DateTime? selectedDate;

  const OutputScreen({
    super.key,
    this.username,
    this.password,
    this.email,
    this.rememberMe,
    this.gender,
    this.country,
    this.age,
    this.selectedDate,
  });

 @override
Widget build(BuildContext context) {
  // استقبل البيانات هون
  final args = ModalRoute.of(context)!.settings.arguments 
               as Map<String, dynamic>;

  return Scaffold(
    appBar: AppBar(
      title: const Text('Form Output'),
    ),
    body: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Username: ${args['username']}'),
          Text('Password: ${args['password']}'),
          Text('Email: ${args['email']}'),
          Text('Remember Me: ${args['rememberMe']}'),
          Text('Gender: ${args['gender']}'),
          Text('Country: ${args['country']}'),
          Text('Age: ${(args['age'] as double).round()}'),
          Text('Selected Date: ${args['selectedDate'] != null 
            ? (args['selectedDate'] as DateTime).toLocal().toString().split(' ')[0] 
            : 'Not selected'}'),
          const SizedBox(height: 20.0),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Go Back'),
          ),
        ],
      ),
    ),
  );
}}