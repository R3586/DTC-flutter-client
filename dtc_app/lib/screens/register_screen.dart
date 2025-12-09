import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _username = TextEditingController();
  final _email = TextEditingController();
  final _fullName = TextEditingController();
  final _password = TextEditingController();
  bool loading = false;
  String? error;

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Registro')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _username,
                decoration: InputDecoration(labelText: 'Username'),
              ),
              TextField(
                controller: _fullName,
                decoration: InputDecoration(labelText: 'Full name'),
              ),
              TextField(
                controller: _email,
                decoration: InputDecoration(labelText: 'Email'),
              ),
              TextField(
                controller: _password,
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              SizedBox(height: 16),
              if (error != null)
                Text(error!, style: TextStyle(color: Colors.red)),
              ElevatedButton(
                onPressed: loading
                    ? null
                    : () async {
                        setState(() {
                          loading = true;
                          error = null;
                        });
                        final body = {
                          'username': _username.text.trim(),
                          'email': _email.text.trim(),
                          'password': _password.text,
                          'full_name': _fullName.text.trim(),
                          'role': 'patient',
                        };
                        final err = await auth.register(body);
                        setState(() {
                          loading = false;
                        });
                        if (err != null) {
                          setState(() => error = err);
                        } else {
                          // ignore: use_build_context_synchronously
                          Navigator.pushReplacementNamed(context, '/home');
                        }
                      },
                child: loading
                    ? CircularProgressIndicator()
                    : Text('Registrar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
