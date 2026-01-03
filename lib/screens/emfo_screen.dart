import 'package:flutter/material.dart';
import '../utils/formatters.dart';

class EmfoScreen extends StatelessWidget {
  final double iFichasPremiadas;
  final double iFichasAPagar;
  final double eFichasPremiadas;
  final double eFichasAPagar;

  const EmfoScreen({
    super.key,
    required this.iFichasPremiadas,
    required this.iFichasAPagar,
    required this.eFichasPremiadas,
    required this.eFichasAPagar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text(
          'EMFO',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: Image.asset(
            'assets/icon/app_icon.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Ingresos'),
            _moneyCard([
              _moneyRow('I-FICHAS PREMIADAS', iFichasPremiadas),
              _moneyRow('I-FICHAS A PAGAR', iFichasAPagar),
            ]),

            const SizedBox(height: 24),

            _sectionTitle('Egresos'),
            _moneyCard([
              _moneyRow('E-FICHAS PREMIADAS', eFichasPremiadas),
              _moneyRow('E-FICHAS A PAGAR', eFichasAPagar),
            ]),

            const SizedBox(height: 32),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC04A8B),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Atrás'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: const Text('Inicio'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ---------- WIDGETS AUXILIARES ----------

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _moneyCard(List<Widget> children) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: children),
      ),
    );
  }

  Widget _moneyRow(String label, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(label)),
          Text(
            monedaAR.format(value), // 👉 "$ 1.234.567,89"
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: value < 0 ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
