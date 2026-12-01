package insurance;

import insurance.pages.*;
import io.cucumber.java.es.*;
import org.junit.jupiter.api.Assertions;

import java.math.BigDecimal;

public class QuoteSteps {
    private VehiclePage vehicle;
    private InsurantPage insurant;
    private ProductPage product;
    private PricePage price;
    private QuotePage quote;

    @Dado("que inicio una cotización para un automóvil")
    public void openVehicle() {
        vehicle = new VehiclePage();
        vehicle.open();
    }

    @Cuando("cargo datos válidos del vehículo")
    public void fillVehicle() {
        vehicle.fillValidData();
    }

    @Entonces("puedo avanzar al formulario del asegurado con la marca {string}")
    public void verifyVehicle(String make) {
        Assertions.assertEquals(make, vehicle.make());
        insurant = vehicle.next();
    }

    @Cuando("ingreso {string} como potencia del motor")
    public void enterPower(String power) {
        vehicle.enterPower(power);
    }

    @Entonces("la aplicación indica que la potencia {string}")
    public void verifyPowerError(String expected) {
        String error = vehicle.powerError();
        Assertions.assertTrue(error.contains(expected), () -> "Mensaje de potencia recibido: " + error);
    }

    @Cuando("cargo datos válidos del asegurado")
    public void fillInsurant() {
        insurant = vehicle.next();
        insurant.fillValidData();
    }

    @Entonces("puedo avanzar al formulario del producto con el nombre {string}")
    public void verifyInsurant(String firstName) {
        Assertions.assertEquals(firstName, insurant.firstName());
        product = insurant.next();
    }

    @Cuando("configuro la cobertura y selecciono el plan Silver")
    public void selectCoverage() {
        product = insurant.next();
        product.fillValidData();
        price = product.next();
        price.selectSilver();
    }

    @Entonces("el plan Silver muestra una prima positiva")
    public void verifyPremium() {
        String displayed = price.silverPremium();
        Assertions.assertTrue(new BigDecimal(displayed.replace(",", "")).signum() > 0,
                () -> "Prima recibida: " + displayed);
    }

    @Cuando("envío la cotización con datos ficticios")
    public void submitQuote() {
        quote = price.next();
        quote.submit();
    }

    @Entonces("la aplicación confirma el envío de la cotización")
    public void verifyQuote() {
        Assertions.assertEquals("Sending e-mail success!", quote.confirmation());
    }
}
