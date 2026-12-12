import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

// name of whoever signed up, the profile tab reads this later
String signedUpName = '';

// null means ok, anything else is the error message shown under the field
String? requiredField(String? v) =>
    (v == null || v.trim().isEmpty) ? 'Required' : null;

final _email = RegExp(r'^\S+@\S+\.\S+$');
final _studentNo = RegExp(r'^\d{4}-\d{5}$');

String? validateName(String? v) => requiredField(v);

String? validateEmail(String? v) {
  if (requiredField(v) != null) return 'Required';
  return _email.hasMatch(v!.trim()) ? null : 'Enter a valid email';
}

String? validateStudentNo(String? v) {
  if (requiredField(v) != null) return 'Required';
  return _studentNo.hasMatch(v!.trim()) ? null : 'Use the format 2024-12345';
}

String? validatePassword(String? v) {
  if (requiredField(v) != null) return 'Required';
  return v!.length >= 8 ? null : 'Use 8 or more characters';
}

// password comes in as a parameter so this works without the widget
String? validateConfirm(String? v, String password) {
  if (requiredField(v) != null) return 'Required';
  return v == password ? null : 'Passwords do not match';
}

// StatefulWidget because saving changes while the app runs
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey =
      GlobalKey<FormState>(); // used to validate all fields at once
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController studentNoController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  bool saving = false; // true while the 1 second fake save runs

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    studentNoController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  // runs when the button is tapped
  Future<void> submit() async {
    // validate runs every validator, false means some field has an error
    if (!_formKey.currentState!.validate()) return;

    setState(() => saving = true);
    await Future.delayed(const Duration(seconds: 1)); // pretend to save

    // page could be gone after the wait so check first
    if (!mounted) return;

    signedUpName = nameController.text.trim();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Account created')));
    context.go('/'); // go not push, user should not come back to sign up
  }

  @override
  Widget build(BuildContext context) {
    // button shows a spinner while saving, text otherwise
    Widget buttonChild = const Text('Create account');
    if (saving) {
      buttonChild = const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Sign up')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                decoration: const InputDecoration(
                  labelText: 'Full name',
                  border: OutlineInputBorder(),
                ),
                validator: validateName,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: validateEmail,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: studentNoController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Student number',
                  hintText: '2024-12345',
                  border: OutlineInputBorder(),
                ),
                validator: validateStudentNo,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: passwordController,
                obscureText: true, // hides the password
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                validator: validatePassword,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: confirmController,
                obscureText: true,
                textInputAction: TextInputAction.done, // last field is Done
                decoration: const InputDecoration(
                  labelText: 'Confirm password',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => validateConfirm(v, passwordController.text),
              ),
              const SizedBox(height: 24),

              // onPressed null disables the button while saving
              FilledButton(
                onPressed: saving ? null : submit,
                child: buttonChild,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
