package insurance.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.support.ui.ExpectedConditions;

public class PricePage extends Page {
    public void selectSilver() {
        visible("selectsilver_price");
        choose("selectsilver");
        wait.until(ExpectedConditions.elementToBeSelected(By.id("selectsilver")));
    }

    public String silverPremium() {
        return visible("selectsilver_price").getText();
    }

    public QuotePage next() {
        click("nextsendquote");
        return new QuotePage();
    }
}
