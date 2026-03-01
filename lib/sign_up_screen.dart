import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:responsive_design/auth_service.dart';
import 'package:responsive_design/profile_card.dart';

class SignUpScreen extends StatefulWidget{
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen>{
  bool _passHidden = true; 

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;
  final _authService = AuthService();

  @override
  void dispose(){
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children:[
                _header(),
                const SizedBox(height: 20),
                _email(),
                const SizedBox(height: 20),
                _password(),
                const SizedBox(height: 20),

                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _createButton(),

                const SizedBox(height: 8),
                _backToLoginButton(),
              ],
            ),
            ),
          ),

        ),
        
        );
  }

  Widget _header(){
    return const Text(
      'Create Account',
      style: TextStyle(fontSize:28, fontWeight: FontWeight.bold),
      textAlign: TextAlign.center,
    );
    
  }

  Widget _email(){
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      decoration: const InputDecoration(
        labelText: 'Email',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.email),
      ),
      validator: (value){
        final v = value?.trim() ?? '';
        if (v.isEmpty) return 'Please enter your email';
        if (!v.contains('@')) return 'Please enter a valid email';
        return null; 
      },
    );
  }

  //pasword validator 
  String? _validateStrongPassword(String? value) {
  final v = value ?? '';

  if (v.isEmpty) return 'Please enter your password';
  if (v.length < 8) return 'Password must be at least 8 characters';

  final hasUpper = RegExp(r'[A-Z]').hasMatch(v);
  final hasLower = RegExp(r'[a-z]').hasMatch(v);
  final hasDigit = RegExp(r'\d').hasMatch(v);
  final hasSymbol = RegExp(r'[^A-Za-z0-9]').hasMatch(v);

  if (!hasUpper) return 'Password must include at least one uppercase letter';
  if (!hasLower) return 'Password must include at least one lowercase letter';
  if (!hasDigit) return 'Password must include at least one number';
  if (!hasSymbol) return 'Password must include at least one symbol';

  return null;
}
  Widget _password(){
    return TextFormField(
      controller: _passwordController,
      obscureText: _passHidden,
      decoration: InputDecoration(
        labelText: 'Password',
        border: const OutlineInputBorder(),
        prefixIcon: const Icon(Icons.lock),
        suffixIcon: IconButton(
          icon: Icon(_passHidden ? Icons.visibility_off: Icons.visibility),
          onPressed: ()  => setState(() => _passHidden = !_passHidden),
        ),
      ),
      validator: _validateStrongPassword,
    );
  }

  Widget _createButton(){
    return ElevatedButton(
      onPressed: _submitSignUp,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16), 
        textStyle: const TextStyle(fontSize: 18),
      ),
      child: const Text('Create Account'),
    );
  }

  Widget _backToLoginButton(){
    return TextButton(
      onPressed: () => Navigator.pop(context),
      child: const Text('Already have an account? Log in'),
      );
  }

  Future<void> _submitSignUp() async{
    if(!_formKey.currentState!.validate()) return;
    
    setState(() => _isLoading = true);

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    try{
      await _authService.signUp(email: email, password: password);

      if (!mounted) return;

      //go straight to profile after sigm up  
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const ProfileCard()),
      );

      // go back to login
    } catch (e){
      if (!mounted) return; 
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    }finally{
      if (mounted) setState(() => _isLoading = false);
    }

  }


}