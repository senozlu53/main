import 'package:flutter/material.dart';
import '../services/supabase_service.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final _urlController = TextEditingController();
  final _anonKeyController = TextEditingController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    final config = await SupabaseService.getConfig();
    setState(() {
      _urlController.text = config['url'] ?? '';
      _anonKeyController.text = config['anonKey'] ?? '';
      _isLoading = false;
    });
  }

  Future<void> _saveConfig() async {
    if (_urlController.text.isEmpty || _anonKeyController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen tüm alanları doldurun')),
      );
      return;
    }

    setState(() => _isLoading = true);
    await SupabaseService.saveConfig(
      _urlController.text.trim(),
      _anonKeyController.text.trim(),
    );

    // Uygulamayı yeniden başlatmak gerekebilir veya Supabase'i burada init edebiliriz
    try {
      await SupabaseService.initialize();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ayarlar kaydedildi')),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Hata: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Supabase Ayarları')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: _urlController,
                    decoration: const InputDecoration(
                      labelText: 'Supabase URL',
                      hintText: 'https://xyz.supabase.co',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _anonKeyController,
                    decoration: const InputDecoration(
                      labelText: 'Anon Key',
                    ),
                    obscureText: true,
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    onPressed: _saveConfig,
                    child: const Text('Kaydet ve Bağlan'),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Kendi Supabase hesabınızı kullanarak verilerinizi senkronize edebilirsiniz.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
    );
  }
}
