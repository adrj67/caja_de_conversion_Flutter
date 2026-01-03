import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/calculos_service.dart';
import 'beneficio_poder_screen.dart';
import '../utils/currency_parser.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<TextEditingController> _controllers = List.generate(
    7,
    (_) => TextEditingController(),
  );

  final CalculosService _calculosService = CalculosService();

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text(
          'Calculadora EMFO',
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
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          child: Column(
            children: [
              _buildInput('Fich. Del cargo Canj. Otros Casinos', _controllers[0]),
              _buildInput('Devolución Fuera del Cargo (P.Tesor.)', _controllers[1]),
              _buildInput('Pagadas por Caja de Publico', _controllers[2]),
              _buildInput('Provenientes de Caja de Empleados', _controllers[3]),
              _buildInput('Beneficio Bruto', _controllers[4]),
              _buildInput('Quebranto Bruto', _controllers[5]),
              _buildInput('Venta de Fichas en Pesos + Dólares', _controllers[6]),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC04A8B),
                      ),
                      onPressed: _limpiarCampos,
                      child: const Text('Limpiar'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_todosCeros()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Ingrese al menos un importe'),
                            ),
                          );
                          return;
                        }

                        final result = _calculosService.calcularBeneficioPoder(
                          fichasOtrosCasinos: parseCurrency(_controllers[0].text),
                          devolucionFueraCargo: parseCurrency(_controllers[1].text),
                          pagadasCajaPublico: parseCurrency(_controllers[2].text),
                          provenientesCajaEmpleados: parseCurrency(_controllers[3].text),
                          beneficioBruto: parseCurrency(_controllers[4].text),
                          quebrantoBruto: parseCurrency(_controllers[5].text),
                          ventaFichas: parseCurrency(_controllers[6].text),
                        );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BeneficioPoderScreen(
                              totalBeneficioNeto: result['totalBeneficioNeto'],
                              poderPublico: result['poderPublico'],
                              analisis: result['analisis'],
                              pagadasCajaPublico:
                                  parseCurrency(_controllers[2].text),
                              devolucionFueraCargo:
                                  parseCurrency(_controllers[1].text),
                            ),
                          ),
                        );
                      },
                      child: const Text('Calcular'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
    );
  }

  Widget _buildInput(String label, TextEditingController controller) {
    return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(
              RegExp(r'^\d*\.?\d{0,2}$'),
            ),
          ],

          decoration: InputDecoration(
            labelText: label,
            prefixText: '\$ ',
            border: InputBorder.none,
          ),
        ),
      )
    );
  }

  void _limpiarCampos() {
    for (final controller in _controllers) {
      controller.clear();
    }
  }

  bool _todosCeros() {
    return _controllers.every(
      (c) => parseCurrency(c.text) == 0,
    );
  }
}
