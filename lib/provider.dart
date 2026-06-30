import 'package:flutter/material.dart';

class Mood {
  final String gifUrl;
  final DateTime date;
  final String moodType;

  Mood(this.gifUrl, this.date, this.moodType);
}

class MoodProvider with ChangeNotifier {
  List<Mood> _moods = [];

  List<Mood> get moods => _moods;

  void addMood(String gifUrl, String moodType) {
    _moods.add(Mood(gifUrl, DateTime.now(), moodType));
    notifyListeners();
  }
}
