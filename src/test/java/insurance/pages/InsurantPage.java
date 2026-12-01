package insurance.pages;

import java.time.LocalDate;

public class InsurantPage extends Page {
    public InsurantPage() {
        visible("firstname");
    }

    public void fillValidData() {
        fill("firstname", "Clara");
        fill("lastname", "Rios");
        date("birthdate", LocalDate.now().minusYears(34));
        choose("genderfemale");
        fill("streetaddress", "Calle Ficticia 123");
        select("country", "Argentina");
        fill("zipcode", "5000");
        fill("city", "Cordoba");
        select("occupation", "Employee");
        choose("cliffdiving");
    }

    public String firstName() {
        return value("firstname");
    }

    public ProductPage next() {
        click("nextenterproductdata");
        return new ProductPage();
    }
}
