import 'package:flutter/material.dart';
import 'package:path_mobile/ui/core/app_theme.dart';
import 'package:path_mobile/ui/core/page_frame.dart';
import 'package:path_mobile/ui/core/responsive.dart';
import 'package:path_mobile/ui/profil/profil_controller.dart';

class GantiPasswordScreen extends StatefulWidget {
  final ProfilController controller;

  const GantiPasswordScreen({super.key, required this.controller});

  @override
  State<GantiPasswordScreen> createState() => _GantiPasswordScreenState();
}

class _GantiPasswordScreenState extends State<GantiPasswordScreen> {
  final _oldController = TextEditingController();
  final _newController = TextEditingController();
  bool _saving = false;

  bool get _canSend =>
      _oldController.text.length >= 8 &&
      _newController.text.length >= 8 &&
      !_saving;

  @override
  void dispose() {
    _oldController.dispose();
    _newController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_canSend) return;
    FocusScope.of(context).unfocus();
    setState(() => _saving = true);

    final err = await widget.controller.resetPassword(
      _oldController.text,
      _newController.text,
    );

    if (!mounted) return;
    setState(() => _saving = false);

    if (err != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(err)));
      return;
    }

    Navigator.of(context).pop();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Kata sandi diperbarui')));
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final h = responsiveHorizontalInset(
          constraints.maxWidth,
          maxWidth: 520,
        );
        final topPad = constraints.maxHeight < 520 ? 16.0 : 32.0;

        return Column(
          children: [
            Padding(
              padding: alignedBackTitlePadding(h),
              child: const BackTitleRow(title: 'Ganti Password'),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(h, topPad, h, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Icon(
                        Icons.lock_open_outlined,
                        size: 28,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Center(
                      child: Text(
                        'Ganti Password',
                        style: TextStyle(
<<<<<<< HEAD
                          fontSize: 22,
=======
                          fontSize: 20,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Center(
                      child: Text(
                        'Masukkan kata sandi lama dan kata sandi baru minimal 8 karakter.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
<<<<<<< HEAD
                          fontSize: 14.5,
=======
                          fontSize: 13.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                          color: AppColors.secondaryText,
                          height: 1.45,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Password Lama',
                      style: TextStyle(
<<<<<<< HEAD
                        fontSize: 15.5,
=======
                        fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _oldController,
                      enabled: !_saving,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                      onChanged: (_) => setState(() {}),
                      onSubmitted: (_) => _submit(),
                      style: const TextStyle(
<<<<<<< HEAD
                        fontSize: 16,
=======
                        fontSize: 15,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                        color: AppColors.text,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Masukkan password lama',
                        hintStyle: const TextStyle(
<<<<<<< HEAD
                          fontSize: 15.5,
=======
                          fontSize: 14.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                          color: AppColors.secondaryText,
                        ),
                        isDense: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppTheme.cardRadius,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Password Baru',
                      style: TextStyle(
<<<<<<< HEAD
                        fontSize: 15.5,
=======
                        fontSize: 14,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                        fontWeight: FontWeight.w600,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _newController,
                      enabled: !_saving,
                      obscureText: true,
                      textInputAction: TextInputAction.done,
                      onChanged: (_) => setState(() {}),
                      onSubmitted: (_) => _submit(),
                      style: const TextStyle(
<<<<<<< HEAD
                        fontSize: 16,
=======
                        fontSize: 15,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                        color: AppColors.text,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Minimal 8 karakter',
                        hintStyle: const TextStyle(
<<<<<<< HEAD
                          fontSize: 15.5,
=======
                          fontSize: 14.5,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                          color: AppColors.secondaryText,
                        ),
                        isDense: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppTheme.cardRadius,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _canSend ? _submit : null,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(46),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppTheme.cardRadius,
                            ),
                          ),
                          textStyle: const TextStyle(
<<<<<<< HEAD
                            fontSize: 16,
=======
                            fontSize: 15,
>>>>>>> 9128f95055b4c03999a99dfdeefe41c9f1fd4fbe
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        child: _saving
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Simpan Password'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
