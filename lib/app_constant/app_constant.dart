import 'dart:math';

import 'package:flutter/material.dart';

class AppConstant{
  static final List<Map<String,dynamic>>defaultQues=[
    {
      "title":"Most Popular",
      "ques":[
        {
          "icon":Icons.ac_unit,
          "color":Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques":"What is AI"
        },
        {
          "icon":Icons.face,
          "color":Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques":"Tell me a Joke"
        },
        {
          "icon":Icons.account_tree_sharp,
          "color":Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques":"Explain me the Concept of Machine Learning"
        },
        {
          "icon":Icons.ac_unit,
          "color":Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques":"What is AI"
        },
        {
          "icon":Icons.cloudy_snowing,
          "color":Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques":"How does Climate change"
        }

      ]
    },
    {
      "title":"Trending",
      "ques":[
        {
          "icon":Icons.heart_broken_sharp,
          "color":Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques":"What is the meaning of life"
        },
        {
          "icon":Icons.face,
          "color":Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques":"Tell me a Joke"
        },

      ]
    },
    {
      "title":"Instagram",
      "ques":[
        {
          "icon":Icons.social_distance,
          "color":Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques":"Who is most followed person "
        },
        {
          "icon":Icons.face,
          "color":Colors.primaries[Random().nextInt(Colors.primaries.length-1)],
          "ques":"Tell me a Joke"
        },

      ]
    }
  ];
}