import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/providers.dart';

class SignInPage extends HookConsumerWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRegister = useState(false);
    final isSubmitting = useState(false);
    final errorMessage = useState<String?>(null);

    final nameController = useTextEditingController();
    final identifierController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();

    Future<void> submit() async {
      final identifier = identifierController.text.trim();
      final password = passwordController.text;
      if (identifier.isEmpty || password.isEmpty) {
        errorMessage.value = 'Please enter your phone/email and password.';
        return;
      }
      if (isRegister.value && nameController.text.trim().isEmpty) {
        errorMessage.value = 'Please enter your full name.';
        return;
      }

      isSubmitting.value = true;
      errorMessage.value = null;
      try {
        final notifier = ref.read(sessionProvider.notifier);
        if (isRegister.value) {
          await notifier.register(
            fullName: nameController.text.trim(),
            phone: identifier,
            password: password,
            email: emailController.text.trim(),
          );
        } else {
          await notifier.signIn(
            identifier: identifier,
            password: password,
          );
        }
      } catch (e) {
        errorMessage.value = e.toString();
      } finally {
        if (context.mounted) {
          isSubmitting.value = false;
        }
      }
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        'SajhaBook',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isRegister.value
                            ? 'Create your salon account'
                            : 'Sign in to manage your salon',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: 20),
                      if (isRegister.value) ...<Widget>[
                        TextField(
                          controller: nameController,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Full Name',
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      TextField(
                        controller: identifierController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText:
                              isRegister.value ? 'Phone Number' : 'Phone or Email',
                        ),
                      ),
                      if (isRegister.value) ...<Widget>[
                        const SizedBox(height: 12),
                        TextField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Email (Optional)',
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      TextField(
                        controller: passwordController,
                        obscureText: true,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => submit(),
                        decoration: const InputDecoration(
                          labelText: 'Password',
                        ),
                      ),
                      if (errorMessage.value != null) ...<Widget>[
                        const SizedBox(height: 12),
                        Text(
                          errorMessage.value!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                            fontSize: 13,
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: isSubmitting.value ? null : submit,
                        child: isSubmitting.value
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(isRegister.value ? 'Create Account' : 'Sign in'),
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: isSubmitting.value
                            ? null
                            : () {
                                errorMessage.value = null;
                                isRegister.value = !isRegister.value;
                              },
                        child: Text(
                          isRegister.value
                              ? 'Already have an account? Sign in'
                              : 'New to SajhaBook? Create an account',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
