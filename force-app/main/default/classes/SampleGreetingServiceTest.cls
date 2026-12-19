/**
 * Tests for SampleGreetingService.
 */
@IsTest
private class SampleGreetingServiceTest {
    @IsTest
    static void greetReturnsDefaultWhenNameBlank() {
        System.assertEquals(
            SampleGreetingService.DEFAULT_GREETING,
            SampleGreetingService.greet(null),
            'A null name should use the default greeting'
        );
        System.assertEquals(
            SampleGreetingService.DEFAULT_GREETING,
            SampleGreetingService.greet('   '),
            'A blank name should use the default greeting'
        );
    }

    @IsTest
    static void greetReturnsPersonalizedMessage() {
        System.assertEquals(
            'Hello, Copado',
            SampleGreetingService.greet(' Copado '),
            'The name should be trimmed and prefixed with Hello'
        );
    }
}