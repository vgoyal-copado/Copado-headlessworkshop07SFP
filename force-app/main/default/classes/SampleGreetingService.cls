/**
 * Sample service that builds a greeting from a name.
 * Blank names fall back to a default greeting. No DML.
 */
public with sharing class SampleGreetingService {
    public static final String DEFAULT_GREETING = 'Hello, World';

    /**
     * Returns "Hello, {name}" after trimming the name.
     * Returns the default greeting when the name is null or blank.
     */
    public static String greet(String name) {
        if (String.isBlank(name)) {
            return DEFAULT_GREETING;
        }
        return 'Hello, ' + name.trim();
    }
}