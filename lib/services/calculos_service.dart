class CalculosService {

  Map<String, dynamic> calcularBeneficioPoder({
    required double fichasOtrosCasinos,
    required double devolucionFueraCargo,
    required double pagadasCajaPublico,
    required double provenientesCajaEmpleados,
    required double beneficioBruto,
    required double quebrantoBruto,
    required double ventaFichas,
  }) {
    final double fichOtros = fichasOtrosCasinos;
    final double devolucion = devolucionFueraCargo;
    final double pagadasPublico = pagadasCajaPublico;
    final double provenientesEmpleados = provenientesCajaEmpleados;
    final double beneficio = beneficioBruto;
    final double quebranto = quebrantoBruto;
    final double venta = ventaFichas;

    // Total Beneficio Neto
    final double totalBeneficioNeto = beneficio - quebranto;

    // Poder del Público
    final double poderPublico =
        venta -
        (pagadasPublico + provenientesEmpleados) -
        totalBeneficioNeto -
        fichOtros +
        devolucion;

    // Análisis
    final bool rescateMayorAlPago =
        pagadasPublico < (poderPublico * -1);

    final String analisis =
        rescateMayorAlPago ? 'RESCATE MAYOR AL PAGO' : 'Normal';

    return {
      'totalBeneficioNeto': totalBeneficioNeto,
      'poderPublico': poderPublico,
      'analisis': analisis,
    };
  }

  Map<String, double> calcularEmfo({
    required double poderPublico,
    required double pagadasCajaPublico,
    required double devolucionFueraCargo,
    required String analisis,
  }) {
    double iFichasPremiadas = 0;
    double iFichasAPagar = 0;
    double eFichasPremiadas = 0;
    double eFichasAPagar = 0;

    if (analisis == 'Normal') {
      iFichasPremiadas = 0;
      iFichasAPagar =
          pagadasCajaPublico + poderPublico - devolucionFueraCargo;

      eFichasPremiadas =
          pagadasCajaPublico + poderPublico - devolucionFueraCargo;

      eFichasAPagar = pagadasCajaPublico;
    } else {
      iFichasPremiadas =
          (poderPublico * -1) + devolucionFueraCargo;

      iFichasAPagar = pagadasCajaPublico;

      eFichasPremiadas = pagadasCajaPublico;

      eFichasAPagar =
          pagadasCajaPublico +
          (poderPublico * -1) +
          devolucionFueraCargo;
    }

    return {
      'iFichasPremiadas': iFichasPremiadas,
      'iFichasAPagar': iFichasAPagar,
      'eFichasPremiadas': eFichasPremiadas,
      'eFichasAPagar': eFichasAPagar,
    };
  }
}
