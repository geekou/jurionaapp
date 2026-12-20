import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:prism_ui/prism_ui.dart';

import 'api_client.dart';
import 'theme.dart';

class ConnectionPage extends StatefulWidget {
  const ConnectionPage({required this.onConnected, super.key});

  final Future<void> Function(JurionaSession) onConnected;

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
    if (loading) return;
    if (baseUrl.text.trim().isEmpty ||
        email.text.trim().isEmpty ||
        password.text.isEmpty) {
      setState(() => error = '请输入后端地址、邮箱和密码');
      return;
    }
    FocusScope.of(context).unfocus();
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
      if (!mounted) return;
      await widget.onConnected(session);
    } on DioException catch (exception) {
      if (!mounted) return;
      final data = exception.response?.data;
      final message = data is Map && data['message'] is String
          ? data['message'] as String
          : null;
      setState(
        () => error = message == null ? '连接失败，请检查地址、账号和密码' : '连接失败：$message',
      );
    } catch (_) {
      if (mounted) setState(() => error = '登录未完成，请重试。');
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(-0.8, -1),
          radius: 1.35,
          colors: [Color(0xFFF4EBDB), jurionaSlate, Color(0xFFEBF0F8)],
          stops: [0, 0.60, 1],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(bottom: keyboard),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = !context.isMobileView && constraints.maxWidth >= 780;
              final gutter = wide ? 32.0 : 16.0;
              const brandWidth = 312.0;
              final form = Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: wide ? 44 : 22,
                  vertical: wide ? 40 : 24,
                ),
                child: _form(context),
              );
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.symmetric(horizontal: gutter, vertical: 24),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight - 48).clamp(
                      0.0,
                      double.infinity,
                    ),
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: wide ? 880 : 460),
                      child: DecoratedBox(
                        decoration: const ShapeDecoration(
                          shape: AppShape.xxl,
                          shadows: [
                            BoxShadow(
                              color: Color(0x141E293B),
                              blurRadius: 36,
                              offset: Offset(0, 14),
                            ),
                            BoxShadow(
                              color: Color(0x081E293B),
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Surface(
                          color: context.colorScheme.surfaceContainerLowest,
                          shape: AppShape.xxl.copyWith(
                            side: BorderSide(
                              color: context.colorScheme.outlineVariant,
                            ),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: wide
                              ? Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: brandWidth,
                                      ),
                                      child: form,
                                    ),
                                    const Positioned(
                                      left: 0,
                                      top: 0,
                                      bottom: 0,
                                      width: brandWidth,
                                      child: _ConnectionBrand(wide: true),
                                    ),
                                  ],
                                )
                              : Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    const _ConnectionBrand(wide: false),
                                    form,
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _form(BuildContext context) {
    final colors = context.colorScheme;
    final caption = AppTextStyle.footnote
        .of(context)
        .copyWith(color: colors.onSurfaceVariant);
    final message = error;
    return FilledInputTheme(
      borderRadius: AppRadius.md,
      fillColor: colors.surfaceContainerLow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              '连接工作台',
              style: AppTextStyle.title1
                  .of(context, emphasized: true)
                  .copyWith(color: jurionaNavy),
            ),
          ),
          const SizedBox(height: 6),
          Text('使用管理员提供的服务器地址和账号登录。', style: caption),
          const SizedBox(height: 24),
          _ConnectionField(
            label: '后端地址',
            child: TextField(
              controller: baseUrl,
              keyboardType: TextInputType.url,
              textInputAction: TextInputAction.next,
              autocorrect: false,
              enableSuggestions: false,
              decoration: const InputDecoration(
                hintText: 'https://juriona.example.com',
              ),
            ),
          ),
          const SizedBox(height: 14),
          _ConnectionField(
            label: '邮箱',
            child: TextField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autocorrect: false,
              enableSuggestions: false,
              decoration: const InputDecoration(hintText: 'name@example.com'),
            ),
          ),
          const SizedBox(height: 14),
          _ConnectionField(
            label: '密码',
            child: SecretTextFormField(
              controller: password,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(hintText: '请输入密码'),
              onFieldSubmitted: (_) => submit(),
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: 14),
            Semantics(
              liveRegion: true,
              child: Surface(
                color: colors.errorContainer,
                shape: AppShape.md,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  child: Text(
                    message,
                    style: caption.copyWith(color: colors.onErrorContainer),
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 22),
          FilledButton(
            onPressed: loading ? null : submit,
            style: const ButtonStyle(minimumSize: Size(0, 50)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (loading) ...[
                  ActivityIndicator(size: 18, color: colors.onSurfaceVariant),
                  const SizedBox(width: 8),
                ],
                Flexible(child: Text(loading ? '连接中…' : '登录工作台')),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '账号由 Juriona 后端管理员创建或邀请注册。',
            textAlign: TextAlign.center,
            style: caption,
          ),
        ],
      ),
    );
  }
}

class _ConnectionField extends StatelessWidget {
  const _ConnectionField({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyle.footnote
              .of(context, emphasized: true)
              .copyWith(color: jurionaNavy),
        ),
        const SizedBox(height: 6),
        Semantics(label: label, child: child),
      ],
    );
  }
}

class _ConnectionBrand extends StatelessWidget {
  const _ConnectionBrand({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context) {
    final iconSize = wide ? 112.0 : 60.0;
    final icon = Surface(
      color: jurionaSlate,
      shape: AppShape.all(
        wide ? 26 : 15,
      ).copyWith(side: const BorderSide(color: jurionaGold)),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        'assets/branding/juriona-icon.jpg',
        width: iconSize,
        height: iconSize,
        fit: BoxFit.cover,
        excludeFromSemantics: true,
      ),
    );
    final identity = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'JURIONA',
          style: (wide ? AppTextStyle.largeTitle : AppTextStyle.title2)
              .of(context, emphasized: true)
              .copyWith(color: jurionaSlate, letterSpacing: 2),
        ),
        const SizedBox(height: 4),
        Text(
          '律师工作台',
          style: AppTextStyle.subheadline
              .of(context)
              .copyWith(color: const Color(0xFFE4C993)),
        ),
      ],
    );
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(1, -1),
          radius: 1.4,
          colors: [Color(0xFF49566A), jurionaNavy, Color(0xFF192335)],
          stops: [0, 0.70, 1],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(wide ? 32 : 20),
        child: wide
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  icon,
                  const SizedBox(height: 28),
                  identity,
                  const SizedBox(height: 24),
                  const SizedBox(
                    width: 32,
                    height: 2,
                    child: ColoredBox(color: jurionaGold),
                  ),
                ],
              )
            : Row(
                children: [
                  icon,
                  const SizedBox(width: 14),
                  Expanded(child: identity),
                ],
              ),
      ),
    );
  }
}
