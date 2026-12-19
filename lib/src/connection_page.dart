import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

import 'api_client.dart';
import 'theme.dart';

class ConnectionPage extends StatefulWidget {
  const ConnectionPage({required this.onConnected, super.key});

  final ValueChanged<JurionaSession> onConnected;

  @override
  State<ConnectionPage> createState() => _ConnectionPageState();
}

class _ConnectionPageState extends State<ConnectionPage> {
  final baseUrl = TextEditingController(text: 'http://localhost:9852');
  final email = TextEditingController();
  final password = TextEditingController();
  bool loading = false;
  String? error;

  @override
  void dispose() {
    baseUrl.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (baseUrl.text.trim().isEmpty ||
        email.text.trim().isEmpty ||
        password.text.isEmpty) {
      setState(() => error = '请输入后端地址、邮箱和密码');
      return;
    }
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final session = await login(
        baseUrl: baseUrl.text,
        email: email.text,
        password: password.text,
      );
      widget.onConnected(session);
    } on DioException catch (exception) {
      final data = exception.response?.data;
      final message = data is Map && data['message'] is String
          ? data['message'] as String
          : null;
      setState(
        () => error = message == null ? '连接失败，请检查地址、账号和密码' : '连接失败：$message',
      );
    } catch (_) {
      setState(() => error = '连接失败，请检查地址、账号和密码');
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: jurionaSlate,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              padding: const EdgeInsets.all(28),
              fill: const Color(0xFFFFFFFF),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'JURIONA',
                    style: TextStyle(
                      color: jurionaNavy,
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '连接你的律师工作台',
                    style: TextStyle(color: Color(0xFF64748B), fontSize: 15),
                  ),
                  const SizedBox(height: 26),
                  _field('后端地址', baseUrl, hint: 'https://juriona.example.com'),
                  const SizedBox(height: 14),
                  _field('邮箱', email, hint: 'lawyer@example.com'),
                  const SizedBox(height: 14),
                  _field('密码', password, hint: '请输入登录密码', obscure: true),
                  if (error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      error!,
                      style: const TextStyle(
                        color: Color(0xFFB42318),
                        fontSize: 13,
                      ),
                    ),
                  ],
                  const SizedBox(height: 22),
                  Card(
                    onPressed: loading ? null : submit,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    fill: jurionaNavy,
                    child: Center(
                      child: Text(
                        loading ? '连接中…' : '连接后端',
                        style: const TextStyle(
                          color: Color(0xFFFFFFFF),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '账号由 Juriona 后端管理员创建或邀请注册。',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    required String hint,
    bool obscure = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: jurionaNavy,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: jurionaSlate,
          ),
        ),
      ],
    );
  }
}
