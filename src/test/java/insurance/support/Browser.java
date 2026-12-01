package insurance.support;

import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;

import java.time.Duration;

public final class Browser {
    private static final ThreadLocal<ChromeDriver> DRIVER = new ThreadLocal<>();

    private Browser() {}

    public static boolean demo() {
        return System.getProperty("qa.mode", "ci").equals("demo");
    }

    public static void start() {
        ChromeOptions options = new ChromeOptions();
        options.addArguments("--no-first-run", "--disable-search-engine-choice-screen");
        if (demo()) {
            options.addArguments("--start-maximized");
        } else {
            options.addArguments("--headless=new", "--window-size=1440,1000", "--disable-dev-shm-usage");
        }
        ChromeDriver driver = new ChromeDriver(options);
        DRIVER.set(driver);
        if (demo()) {
            driver.manage().window().maximize();
        }
        driver.manage().timeouts().pageLoadTimeout(Duration.ofSeconds(45));
    }

    public static ChromeDriver driver() {
        return DRIVER.get();
    }

    public static void stop() {
        try {
            if (driver() != null) {
                driver().quit();
            }
        } finally {
            DRIVER.remove();
        }
    }
}
