package insurance.support;

import io.cucumber.plugin.ConcurrentEventListener;
import io.cucumber.plugin.event.*;

public class ConsoleLog implements ConcurrentEventListener {
    @Override
    public void setEventPublisher(EventPublisher publisher) {
        publisher.registerHandlerFor(TestCaseStarted.class,
                event -> System.out.println("\nEscenario: " + event.getTestCase().getName()));
        publisher.registerHandlerFor(TestStepStarted.class, event -> {
            if (event.getTestStep() instanceof PickleStepTestStep step) {
                System.out.println("  " + step.getStep().getKeyword() + step.getStep().getText());
            }
        });
    }
}
