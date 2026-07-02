import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediadex_app/features/Media/media_provider.dart';

class MediaPage extends ConsumerWidget {
  const MediaPage({super.key, required this.token});

  final String token;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
  var mediaManager = ref.read(mediaProvider.notifier);
  var media = mediaManager.fetchMedia(token);

    return MaterialApp(
      home: Column(
        spacing: 10,
        children: [
          ListView.builder(
            itemCount: media.length,
            itemBuilder: (context, index) {
              ResumeMediaCard(
                title: media[index].name,
                type: media[index].type,
                status: media[index].status,
                rating: media[index].rating,
                image: media[index].image
                );
            }
          )
        ],
      ),
    );
  }
}

class ResumeMediaCard extends StatelessWidget {
  const ResumeMediaCard({
    super.key,
    required this.title,
    required this.type,
    required this.status,
    required this.rating,
    required this.image
  });

  final String title;
  final String type;
  final String status;
  final double rating;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            border: Border.all(
              width: 2,
            ),
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
              image: NetworkImage(image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          child: Column(
            children: [
              Text(title),
              Row(
                children: [
                  Text(type),
                  Text(status),
                ],
              ),
              Text(rating.toString()),
            ],
          ),
        ),
      ],
    );
  }
}