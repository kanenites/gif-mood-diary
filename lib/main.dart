import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider.dart';
import 'selectpage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MoodProvider(),
      child: MaterialApp(
        title: 'GIF Mood Diary',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: MoodDiaryHomePage(),
      ),
    );
  }
}

class MoodDiaryHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('images/branding/kunals_lab_logo.png'),
        ),
        title: Text('GIF Mood Diary'),
      ),
      body: Column(
        children: [
          Expanded(
            child: MoodListView(),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SelectGifPage()),
                );
              },
              child: Text('Select Mood GIF'),
            ),
          ),
        ],
      ),
    );
  }
}

class MoodListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final moodProvider = Provider.of<MoodProvider>(context);
    return ListView.builder(
      itemCount: moodProvider.moods.length,
      itemBuilder: (context, index) {
        final mood = moodProvider.moods[index];
        return Card(
          margin: EdgeInsets.all(10),
          child: Column(
            children: [
              Image.network(
                mood.gifUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              ListTile(
                title: Text(mood.moodType),
                subtitle: Text(mood.date.toIso8601String()),
              ),
            ],
          ),
        );
      },
    );
  }
}
