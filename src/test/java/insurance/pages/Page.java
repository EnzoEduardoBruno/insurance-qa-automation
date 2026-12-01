package insurance.pages;

import insurance.support.Browser;
import org.openqa.selenium.*;
import org.openqa.selenium.support.ui.*;

import java.time.Duration;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.function.Consumer;

abstract class Page {
    protected final WebDriver driver = Browser.driver();
    protected final WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(25));

    protected WebElement visible(String id) {
        return visible(By.id(id));
    }

    protected WebElement visible(By locator) {
        return wait.until(ExpectedConditions.visibilityOfElementLocated(locator));
    }

    protected void click(String id) {
        action(By.id(id), WebElement::click);
    }

    protected void choose(String id) {
        // Idealforms dibuja la casilla en un span dentro de la etiqueta.
        action(By.xpath("//input[@id='" + id + "']/parent::label/span"), WebElement::click);
    }

    protected void fill(String id, String value) {
        action(By.id(id), element -> {
            element.clear();
            element.sendKeys(value, Keys.TAB);
        });
    }

    protected void date(String id, LocalDate date) {
        fill(id, date.format(DateTimeFormatter.ofPattern("MM/dd/uuuu")));
    }

    protected void select(String id, String value) {
        action(By.id(id), element -> new Select(element).selectByValue(value));
    }

    protected String value(String id) {
        return visible(id).getDomProperty("value");
    }

    private void action(By locator, Consumer<WebElement> interaction) {
        WebElement element = wait.until(ExpectedConditions.elementToBeClickable(locator));
        if (!Browser.demo()) {
            interaction.accept(element);
            return;
        }
        JavascriptExecutor js = (JavascriptExecutor) driver;
        String outline = (String) js.executeScript("""
                arguments[0].scrollIntoView({block:'center'});
                const previous = arguments[0].style.outline;
                arguments[0].style.outline = '3px solid #ff6400';
                return previous;
                """, element);
        try {
            Thread.sleep(Long.getLong("qa.pause.ms", 1000L));
        } catch (InterruptedException interrupted) {
            Thread.currentThread().interrupt();
            throw new IllegalStateException("Demostración interrumpida", interrupted);
        } finally {
            js.executeScript("arguments[0].style.outline = arguments[1]", element, outline);
        }
        interaction.accept(element);
    }
}
