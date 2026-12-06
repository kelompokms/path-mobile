import 'package:flutter/material.dart';
import '../models/materi_model.dart';
import 'post_card.dart';

class MateriCard extends StatelessWidget {
  final MateriModel data;
  final VoidCallback? onTap;

  const MateriCard({super.key, required this.data, this.onTap});

  @override
  Widget build(BuildContext context) {
    return PostCard(
      icon: Icons.menu_book_outlined,
      label: 'Materi Baru:',
      title: data.title,
      date: data.postedAt,
      onTap: onTap,
    );
  }
}