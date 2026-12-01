package insurance.pages;

import org.openqa.selenium.By;

public class QuotePage extends Page {
    public QuotePage() {
        visible("email");
    }

    public void submit() {
        String samplePassword = "DemoOnly123!";
        fill("email", "clara.rios@example.com");
        fill("username", "clarariosqa");
        fill("password", samplePassword);
        fill("confirmpassword", samplePassword);
        click("sendemail");
    }

    public String confirmation() {
        return visible(By.cssSelector(".sweet-alert.showSweetAlert h2")).getText();
    }
}
