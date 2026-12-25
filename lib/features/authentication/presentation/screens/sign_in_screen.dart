import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/route_guard.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/features/authentication/domain/credential_rules.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_text_field.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/fade_in.dart';
import 'package:travluv/shared/widgets/responsive.dart';

/// Sign-in and registration. Returns to the page that required an account.
class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({this.register = false, this.from, super.key});

  final bool register;
  final String? from;

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    final auth = ref.read(authControllerProvider.notifier);
    final email = _email.text.trim();
    if (widget.register) {
      await auth.register(
        name: _name.text.trim(),
        email: email,
        password: _password.text,
      );
    } else {
      await auth.signIn(email: email, password: _password.text);
    }
    await _leave();
  }

  /// The router guard replaces this page when it is the only one. When it was
  /// opened on top of another page, the guard does not see it.
  Future<void> _leave() async {
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
    final target = safeReturnPath(widget.from);
    if (target != null) {
      context.pushReplacement(target);
    } else if (context.canPop()) {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final register = widget.register;
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: _form,
        child: AutofillGroup(
          child: ReadableBody(
            children: [
              FadeIn(
                child: Text(
                  register ? l10n.registerTitle : l10n.signInTitle,
                  style: context.text.headlineMedium,
                ),
              ),
              if (register)
                AppTextField(
                  label: l10n.fullName,
                  controller: _name,
                  autofillHints: const [AutofillHints.name],
                  validator: (value) =>
                      value!.trim().isEmpty ? l10n.fieldRequired : null,
                ),
              AppTextField(
                label: l10n.email,
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                validator: (value) =>
                    CredentialRules.isEmail(value!) ? null : l10n.emailInvalid,
              ),
              AppTextField(
                label: l10n.password,
                controller: _password,
                obscure: true,
                textInputAction: TextInputAction.done,
                autofillHints: [
                  register ? AutofillHints.newPassword : AutofillHints.password,
                ],
                validator: (value) {
                  if (value!.isEmpty) return l10n.fieldRequired;
                  return register && !CredentialRules.isPassword(value)
                      ? l10n.passwordTooShort(CredentialRules.minPasswordLength)
                      : null;
                },
              ),
              AppButton(
                label: register ? l10n.register : l10n.signIn,
                onPressed: _submit,
              ),
              AppButton(
                label: register ? l10n.haveAccount : l10n.needAccount,
                style: AppButtonStyle.text,
                onPressed: () => context.replace(
                  register
                      ? AppRoutes.signInFrom(widget.from)
                      : AppRoutes.registerFrom(widget.from),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
