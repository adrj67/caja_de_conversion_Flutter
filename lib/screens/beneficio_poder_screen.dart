import 'package:flutter/material.dart';
import '../services/calculos_service.dart';
import 'emfo_screen.dart';
import '../utils/formatters.dart';



class BeneficioPoderScreen extends StatelessWidget {
  final double totalBeneficioNeto;
  final double poderPublico;
  final String analisis;
  final double pagadasCajaPublico;
  final double devolucionFueraCargo;

  const BeneficioPoderScreen({
    super.key,
    required this.totalBeneficioNeto,
    required this.poderPublico,
    required this.analisis,
    required this.pagadasCajaPublico,
    required this.devolucionFueraCargo,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text(
          'Beneficio - Poder',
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

      body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildMoneyItem('Total Beneficio Neto',totalBeneficioNeto),
              _buildMoneyItem('Poder del Público', poderPublico),
              _buildTextItem('Análisis', analisis),
              const Spacer(),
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
                        // Navegación a Pantalla 2 en el próximo paso
                        final service = CalculosService();
        
                        final emfo = service.calcularEmfo(
                          poderPublico: poderPublico,
                          pagadasCajaPublico: pagadasCajaPublico, // se pasa correctamente en el Paso 6
                          devolucionFueraCargo: devolucionFueraCargo, // se pasa correctamente en el Paso 6
                          analisis: analisis,
                        );
        
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EmfoScreen(
                              iFichasPremiadas: emfo['iFichasPremiadas']!,
                              iFichasAPagar: emfo['iFichasAPagar']!,
                              eFichasPremiadas: emfo['eFichasPremiadas']!,
                              eFichasAPagar: emfo['eFichasAPagar']!,
                            ),
                          ),
                        );
                      },
                      child: const Text('Continuar'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
    );
  }

  Widget _buildMoneyItem(String label, double value) {
    final bool esNegativo = value < 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            monedaAR.format(value),
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: esNegativo ? Colors.red : Colors.green,//const Color(0xFF8B0653),
            ),
          ),
        ],
      ),
    );
  }

 Widget _buildTextItem(String label, String value) {
    final bool esRescate = value.toUpperCase().contains('RESCATE');

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: esRescate ? Colors.red : Colors.green,
            ),
          ),
        ],
      ),
    );
  }

}
