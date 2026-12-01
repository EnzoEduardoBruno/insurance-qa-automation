package insurance.pages;

import org.openqa.selenium.By;

import java.time.LocalDate;

public class VehiclePage extends Page {
    public void open() {
        driver.get(System.getProperty("qa.base.url", "https://sampleapp.tricentis.com/101/"));
        click("nav_automobile");
        visible("make");
    }

    public void fillValidData() {
        select("make", "Audi");
        enterPower("110");
        date("dateofmanufacture", LocalDate.now().minusYears(4));
        select("numberofseats", "5");
        select("fuel", "Petrol");
        fill("listprice", "30000");
        fill("annualmileage", "12000");
    }

    public String make() {
        return value("make");
    }

    public void enterPower(String power) {
        fill("engineperformance", power);
    }

    public String powerError() {
        click("engineperformance");
        return visible(By.xpath("//input[@id='engineperformance']/../span[contains(@class,'error')]")).getText();
    }

    public InsurantPage next() {
        click("nextenterinsurantdata");
        return new InsurantPage();
    }
}
