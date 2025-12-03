import 'package:flutter/material.dart';
import 'package:manaya/main.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  // Contrôleurs
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar:
          true, // Pour que le dégradé monte derrière l'AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.mediumPurple,
              AppColors.darkPurple,
            ], // Inversion subtile
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const Text(
                    "Créer un compte",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Rejoignez la communauté des joueurs en vous inscrivant",
                    style: TextStyle(color: AppColors.softPink, fontSize: 16),
                  ),
                  const SizedBox(height: 40),

                  // Champ Nom
                  TextFormField(
                    controller: _nameController,
                    style: const TextStyle(color: AppColors.darkPurple),
                    decoration: const InputDecoration(
                      hintText: "Nom complet",
                      prefixIcon: Icon(
                        Icons.person,
                        color: AppColors.darkPurple,
                      ),
                    ),
                    validator: (value) =>
                        value!.isEmpty ? "Entrez votre nom" : null,
                  ),
                  const SizedBox(height: 20),

                  // Champ Email
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    style: const TextStyle(color: AppColors.darkPurple),
                    decoration: const InputDecoration(
                      hintText: "Email",
                      prefixIcon: Icon(
                        Icons.email,
                        color: AppColors.darkPurple,
                      ),
                    ),
                    validator: (value) =>
                        value!.contains('@') ? null : "Email invalide",
                  ),
                  const SizedBox(height: 20),

                  // Champ Mot de passe
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    style: const TextStyle(color: AppColors.darkPurple),
                    decoration: const InputDecoration(
                      hintText: "Mot de passe",
                      prefixIcon: Icon(Icons.lock, color: AppColors.darkPurple),
                    ),
                    validator: (value) =>
                        value!.length < 6 ? "Minimum 6 caractères" : null,
                  ),
                  const SizedBox(height: 20),

                  // Champ Confirmation Mot de passe
                  TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: true,
                    style: const TextStyle(color: AppColors.darkPurple),
                    decoration: const InputDecoration(
                      hintText: "Confirmer mot de passe",
                      prefixIcon: Icon(
                        Icons.lock_outline,
                        color: AppColors.darkPurple,
                      ),
                    ),
                    validator: (value) {
                      if (value != _passwordController.text) {
                        return "Les mots de passe ne correspondent pas";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 40),

                  // Bouton Inscription
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          // Logique d'inscription ici
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Traitement en cours...'),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.softPink,
                        foregroundColor: AppColors.darkPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 5,
                      ),
                      child: const Text(
                        "S'INSCRIRE",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Retour Login
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Déjà un compte ? ",
                        style: TextStyle(color: Colors.white70),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Se connecter",
                          style: TextStyle(
                            color: AppColors.palePink,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.palePink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
