import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'provider.dart';

class SelectGifPage extends StatefulWidget {
  @override
  _SelectGifPageState createState() => _SelectGifPageState();
}

class _SelectGifPageState extends State<SelectGifPage> {
  final Map<String, List<String>> moodGifs = {
    'Happy': [
      'https://media.tenor.com/r5iwxniQriUAAAAC/happy-friends.gif',
      'https://media0.giphy.com/media/YnBntKOgnUSBkV7bQH/200.gif?cid=790b76115kosp8uy99wlbj94mfqx0hsw8kwkjsf70kpq1cyb&ep=v1_gifs_search&rid=200.gif&ct=g',
      'https://i.pinimg.com/originals/df/6c/c5/df6cc553770a81cf49ba84eabe1927e9.gif',
      'https://i0.wp.com/media2.giphy.com/media/xThuWp2hJABbmc20Ew/giphy.gif'
    ],
    'Sad': [
      'https://media3.giphy.com/media/XcjZmyziQD1W8dnbIB/200w.gif?cid=6c09b952vgxgizzg2gq114iahhh3te4r9nhwecyumofnh4d2&ep=v1_gifs_search&rid=200w.gif&ct=g',
      'https://media1.giphy.com/media/VJBd91kUU5FJtcDUvL/200w.gif?cid=6c09b952vgxgizzg2gq114iahhh3te4r9nhwecyumofnh4d2&ep=v1_gifs_search&rid=200w.gif&ct=g',
      'https://media4.giphy.com/media/L0rChNMtyQBCmQRvi6/200w.gif?cid=6c09b952vgxgizzg2gq114iahhh3te4r9nhwecyumofnh4d2&ep=v1_gifs_search&rid=200w.gif&ct=g',
      'https://i.makeagif.com/media/12-12-2015/y_Aexk.gif'
    ],
    'Excited': [
      'https://media.tenor.com/NduS8102QA0AAAAC/so-excited.gif',
      'https://i.pinimg.com/originals/b2/d8/2f/b2d82faf3a5eac960ae2db1d033b213f.gif',
      'https://media1.giphy.com/media/U4FhMKBEwcEhZ2YE9d/200w.gif?cid=6c09b9524384wjdma7d2l6gnzbrv6t8lozycy8rnqaw4xr2o&ep=v1_gifs_search&rid=200w.gif&ct=g',
      'https://i.gifer.com/NHXR.gif'
    ],
    'Angry': [
      'https://i.pinimg.com/originals/8c/ab/e6/8cabe65984248390cceab9b8b7b2ef62.gif',
      'https://i.pinimg.com/originals/db/68/c9/db68c99fda264cbf05a9fb6249f837fe.gif',
      'https://66.media.tumblr.com/tumblr_m08nr9b0g11rqfhi2o1_400.gif',
      'https://i.pinimg.com/originals/24/9c/32/249c322d8577ca5c3ffe93df45965ab4.gif'
    ],
  };

  final List<String> moodTypes = ['Happy', 'Sad', 'Excited', 'Angry'];
  String selectedMoodType = 'Happy';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select a GIF'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DropdownButton<String>(
              value: selectedMoodType,
              onChanged: (String? newValue) {
                setState(() {
                  selectedMoodType = newValue!;
                });
              },
              items: moodTypes.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: moodGifs[selectedMoodType]!.length,
              itemBuilder: (context, index) {
                final gifUrl = moodGifs[selectedMoodType]![index];
                return GestureDetector(
                  onTap: () {
                    Provider.of<MoodProvider>(context, listen: false)
                        .addMood(gifUrl, selectedMoodType);
                    Navigator.pop(context);
                  },
                  child: Image.network(gifUrl),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
