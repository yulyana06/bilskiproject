import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/theme_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/user_progress_provider.dart';
import '../l10n/app_localizations.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  DateTime? _date;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final isDark = ref.watch(themeProvider) == ThemeMode.dark;
    final progress = ref.watch(userProgressProvider);

    final titleStyle = Theme.of(context)
        .textTheme
        .titleMedium
        ?.copyWith(fontWeight: FontWeight.w600);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [

        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(t.get('dark'), style: titleStyle),
                Switch(
                  value: isDark,
                  onChanged: (_) =>
                      ref.read(themeProvider.notifier).toggle(),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),


        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.get('language'), style: titleStyle),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () =>
                          ref.read(localeProvider.notifier).setLang('en'),
                      child: const Text('EN'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () =>
                          ref.read(localeProvider.notifier).setLang('pl'),
                      child: const Text('PL'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),


        if (progress != null) ...[
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(progress.name, style: titleStyle),
                  const SizedBox(height: 4),
                  Text(
                    'Learning for ${progress.daysLearning} days',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],


        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.get('form'), style: titleStyle),
                  const SizedBox(height: 12),

                  TextFormField(
                    controller: _controller,
                    decoration: InputDecoration(
                      labelText: t.get('name'),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (v) =>
                    v == null || v.isEmpty ? t.get('error') : null,
                  ),

                  const SizedBox(height: 12),

                  OutlinedButton.icon(
                    icon: const Icon(Icons.calendar_today),
                    label: Text(
                      _date == null
                          ? t.get('date')
                          : _date!
                          .toLocal()
                          .toString()
                          .split(' ')[0],
                    ),
                    onPressed: () async {
                      final d = await showDatePicker(
                        context: context,
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                        initialDate: DateTime.now(),
                      );
                      if (d != null) {
                        setState(() => _date = d);
                      }
                    },
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate() &&
                            _date != null) {
                          ref
                              .read(userProgressProvider.notifier)
                              .save(_controller.text, _date!);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(t.get('submit'))),
                          );
                        }
                      },
                      child: Text(t.get('submit')),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
