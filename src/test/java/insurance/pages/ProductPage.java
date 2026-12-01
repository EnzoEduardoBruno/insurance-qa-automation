package insurance.pages;

import java.time.LocalDate;

public class ProductPage extends Page {
    public ProductPage() {
        visible("startdate");
    }

    public void fillValidData() {
        date("startdate", LocalDate.now().plusMonths(2));
        select("insurancesum", "7000000");
        select("meritrating", "Bonus 1");
        select("damageinsurance", "Partial Coverage");
        choose("EuroProtection");
        select("courtesycar", "Yes");
    }

    public PricePage next() {
        click("nextselectpriceoption");
        return new PricePage();
    }
}
