package insurance.support;

import io.cucumber.java.After;
import io.cucumber.java.Before;
import io.cucumber.java.Scenario;
import org.openqa.selenium.OutputType;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.UUID;

public class Hooks {
    @Before
    public void openBrowser() {
        Browser.start();
    }

    @After
    public void closeBrowser(Scenario scenario) {
        try {
            if (scenario.isFailed() && Browser.driver() != null) {
                byte[] screenshot = Browser.driver().getScreenshotAs(OutputType.BYTES);
                scenario.attach(screenshot, "image/png", "Chrome al fallar");
                Path folder = Path.of(System.getProperty("qa.run.dir", "target"), "screenshots");
                Files.createDirectories(folder);
                Files.write(folder.resolve(scenario.getName().replaceAll("[^a-zA-Z0-9]+", "-")
                        + "-" + UUID.randomUUID() + ".png"), screenshot);
            }
        } catch (Exception evidenceFailure) {
            scenario.log("Error al guardar evidencia: " + evidenceFailure);
        } finally {
            Browser.stop();
        }
    }
}
