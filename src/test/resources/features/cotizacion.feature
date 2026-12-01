# language: es
@regression
Característica: Cotización de un seguro de automóvil

  Antecedentes:
    Dado que inicio una cotización para un automóvil

  @smoke @positive
  Escenario: Cargar los datos del vehículo
    Cuando cargo datos válidos del vehículo
    Entonces puedo avanzar al formulario del asegurado con la marca "Audi"

  @negative
  Escenario: Validar una potencia obligatoria
    Cuando ingreso "" como potencia del motor
    Entonces la aplicación indica que la potencia "mandatory"

  @negative
  Escenario: Rechazar una potencia fuera de rango
    Cuando ingreso "2001" como potencia del motor
    Entonces la aplicación indica que la potencia "2000"

  @positive
  Escenario: Cargar los datos del asegurado
    Cuando cargo datos válidos del vehículo
    Y cargo datos válidos del asegurado
    Entonces puedo avanzar al formulario del producto con el nombre "Clara"

  @positive
  Escenario: Seleccionar el plan Silver
    Cuando cargo datos válidos del vehículo
    Y cargo datos válidos del asegurado
    Y configuro la cobertura y selecciono el plan Silver
    Entonces el plan Silver muestra una prima positiva

  @smoke @positive @e2e
  Escenario: Completar y enviar una cotización de automóvil
    Cuando cargo datos válidos del vehículo
    Y cargo datos válidos del asegurado
    Y configuro la cobertura y selecciono el plan Silver
    Y envío la cotización con datos ficticios
    Entonces la aplicación confirma el envío de la cotización
