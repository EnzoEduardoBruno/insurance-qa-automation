# language: es
@regression
Característica: Paso a paso de los casos de prueba de cotización de automóvil
  Guía para recorrer manualmente los seis casos de cotizacion.feature.
  Cada caso empieza en una sesión nueva. Las fechas se ingresan en formato MM/DD/AAAA.

  Antecedentes:
    Dado que abro "https://sampleapp.tricentis.com/101/" en una sesión nueva
    Y selecciono "Automobile" en la navegación
    Y veo el formulario "Enter Vehicle Data"

  @smoke @positive
  Escenario: CP-01 Cargar los datos del vehículo
    Cuando completo el formulario del vehículo con estos datos:
      | Campo | Valor |
      | Make | Audi |
      | Engine Performance [kW] | 110 |
      | Date of Manufacture | fecha actual menos 4 años |
      | Number of Seats | 5 |
      | Fuel Type | Petrol |
      | List Price [$] | 30000 |
      | Annual Mileage [mi] | 12000 |
    Entonces la marca seleccionada es "Audi"
    Cuando hago clic en "Next"
    Entonces se muestra el formulario "Enter Insurant Data"

  @negative
  Escenario: CP-02 Validar una potencia obligatoria
    Cuando dejo vacío el campo "Engine Performance [kW]"
    Y salgo del campo y vuelvo a hacer clic en él
    Entonces se muestra junto al campo un mensaje que contiene "mandatory"

  @negative
  Escenario: CP-03 Rechazar la primera potencia por encima del máximo
    Cuando ingreso "2001" en el campo "Engine Performance [kW]"
    Y salgo del campo y vuelvo a hacer clic en él
    Entonces se muestra junto al campo un mensaje de rango que contiene "2000"

  @positive
  Escenario: CP-04 Cargar los datos del asegurado
    Cuando completo el formulario del vehículo con estos datos:
      | Campo | Valor |
      | Make | Audi |
      | Engine Performance [kW] | 110 |
      | Date of Manufacture | fecha actual menos 4 años |
      | Number of Seats | 5 |
      | Fuel Type | Petrol |
      | List Price [$] | 30000 |
      | Annual Mileage [mi] | 12000 |
    Y hago clic en "Next" para abrir "Enter Insurant Data"
    Y completo el formulario del asegurado con estos datos:
      | Campo | Valor |
      | First Name | Clara |
      | Last Name | Rios |
      | Date of Birth | fecha actual menos 34 años |
      | Gender | Female |
      | Street Address | Calle Ficticia 123 |
      | Country | Argentina |
      | Zip Code | 5000 |
      | City | Cordoba |
      | Occupation | Employee |
      | Hobbies | Cliff Diving |
    Entonces "First Name" muestra "Clara"
    Cuando hago clic en "Next"
    Entonces se muestra el formulario "Enter Product Data"

  @positive
  Escenario: CP-05 Seleccionar el plan Silver
    Cuando completo el formulario del vehículo con estos datos:
      | Campo | Valor |
      | Make | Audi |
      | Engine Performance [kW] | 110 |
      | Date of Manufacture | fecha actual menos 4 años |
      | Number of Seats | 5 |
      | Fuel Type | Petrol |
      | List Price [$] | 30000 |
      | Annual Mileage [mi] | 12000 |
    Y hago clic en "Next" para abrir "Enter Insurant Data"
    Y completo el formulario del asegurado con estos datos:
      | Campo | Valor |
      | First Name | Clara |
      | Last Name | Rios |
      | Date of Birth | fecha actual menos 34 años |
      | Gender | Female |
      | Street Address | Calle Ficticia 123 |
      | Country | Argentina |
      | Zip Code | 5000 |
      | City | Cordoba |
      | Occupation | Employee |
      | Hobbies | Cliff Diving |
    Y hago clic en "Next" para abrir "Enter Product Data"
    Y completo el formulario del producto con estos datos:
      | Campo | Valor |
      | Start Date | fecha actual más 2 meses |
      | Insurance Sum [$] | 7000000 |
      | Merit Rating | Bonus 1 |
      | Damage Insurance | Partial Coverage |
      | Optional Products | Euro Protection |
      | Courtesy Car | Yes |
    Y hago clic en "Next" para abrir "Select Price Option"
    Y selecciono el plan "Silver"
    Entonces el plan "Silver" queda seleccionado
    Y su prima es mayor que cero

  @smoke @positive @e2e
  Escenario: CP-06 Completar y enviar una cotización de automóvil
    Cuando completo el formulario del vehículo con estos datos:
      | Campo | Valor |
      | Make | Audi |
      | Engine Performance [kW] | 110 |
      | Date of Manufacture | fecha actual menos 4 años |
      | Number of Seats | 5 |
      | Fuel Type | Petrol |
      | List Price [$] | 30000 |
      | Annual Mileage [mi] | 12000 |
    Y hago clic en "Next" para abrir "Enter Insurant Data"
    Y completo el formulario del asegurado con estos datos:
      | Campo | Valor |
      | First Name | Clara |
      | Last Name | Rios |
      | Date of Birth | fecha actual menos 34 años |
      | Gender | Female |
      | Street Address | Calle Ficticia 123 |
      | Country | Argentina |
      | Zip Code | 5000 |
      | City | Cordoba |
      | Occupation | Employee |
      | Hobbies | Cliff Diving |
    Y hago clic en "Next" para abrir "Enter Product Data"
    Y completo el formulario del producto con estos datos:
      | Campo | Valor |
      | Start Date | fecha actual más 2 meses |
      | Insurance Sum [$] | 7000000 |
      | Merit Rating | Bonus 1 |
      | Damage Insurance | Partial Coverage |
      | Optional Products | Euro Protection |
      | Courtesy Car | Yes |
    Y hago clic en "Next" para abrir "Select Price Option"
    Y selecciono el plan "Silver"
    Y hago clic en "Next" para abrir "Send Quote"
    Y completo los datos de envío:
      | Campo | Valor |
      | E-Mail | clara.rios@example.com |
      | Username | clarariosqa |
      | Password | DemoOnly123! |
      | Confirm Password | DemoOnly123! |
    Y hago clic en "Send"
    Entonces la aplicación muestra "Sending e-mail success!"
