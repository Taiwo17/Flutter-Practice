import 'package:flutter/material.dart';
import 'package:practice/data/constants.dart';
import 'package:practice/views/pages/course_page.dart';
import 'package:practice/widget/container_widget.dart';
import 'package:practice/widget/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> lists = [
      KValue.keyConcept,
      KValue.basicLayout,
      KValue.fixBugs,
      KValue.cleanUI,
    ];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 5.0),
            HeroWidget(title: 'Flutter Mapp', nextPage: CoursePage()),
            SizedBox(height: 10.0),
            /*   Column(
              children: List.generate(5, (index) {
                return ContainerWidget(
                  title: 'Basic Layout',
                  description: 'This is a description',
                );
              }),
            ), */
            // Second method
            ...List.generate(lists.length, (index) {
              return ContainerWidget(
                title: lists.elementAt(index),
                description: 'This is a description',
              );
            }),
          ],
        ),
      ),
    );
  }
}
