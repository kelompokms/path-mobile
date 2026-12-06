import 'package:flutter/material.dart';
import 'widgets/registered_classes_view.dart';

class KelasPage extends StatelessWidget {
  const KelasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const RegisteredClassesView(
      breadcrumbRoot: 'Kelas',
      emptyMessage: 'Anda belum bergabung kelas manapun',
    );
  }
}