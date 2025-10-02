import 'package:flutter/material.dart';
import 'package:formulario/logo.dart';

class Tela2 extends StatelessWidget {
  const Tela2({super.key});

  @override
  Widget build(BuildContext context) {
    // Recibir datos de la Tela1
    final arguments =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>?;

    final String nome = arguments?['nome'] ?? 'Não informado';
    final String email = arguments?['email'] ?? 'Não informado';
    final String telefone = arguments?['telefone'] ?? 'Não informado';

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dados Cadastrados"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 5, 177, 162),
        foregroundColor: Colors.white,
      ),
      body: Container(
        width: double.infinity, // para usar toda a largura da tela
        margin: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Logo(),
            const SizedBox(height: 15),

            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Seus Dados",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 15),

                    _buildInfoRow("Nome:", nome, Icons.person),

                    const SizedBox(height: 15),

                    _buildInfoRow("e-mail:", email, Icons.email),

                    const SizedBox(height: 15),

                    _buildInfoRow("Telefone:", telefone, Icons.phone),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },

                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: const Color.fromARGB(255, 5, 177, 162),
                ),
                child: const Text(
                  "Voltar",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.grey, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 5),
              Text(value, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }
}
