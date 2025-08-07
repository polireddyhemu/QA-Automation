# QA Automation Project - Java Selenium Framework

A comprehensive test automation framework built with Java, Selenium WebDriver, and TestNG.

## Features

- **Selenium WebDriver 4.15.0**: Latest WebDriver for cross-browser testing
- **TestNG 7.8.0**: Powerful testing framework with parallel execution
- **Page Object Model**: Maintainable test design pattern
- **Cross-browser Support**: Chrome, Firefox, Edge, Safari
- **Allure Reporting**: Beautiful and detailed test reports
- **Parallel Execution**: Run tests in parallel for faster execution
- **Configuration Management**: Environment-based settings
- **Data-Driven Testing**: Support for test data management
- **Logging**: Comprehensive logging with Logback
- **Screenshot Capture**: Automatic screenshots on test failure

## Project Structure

```
qa-automation/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/
│   │   │       └── qaautomation/
│   │   │           ├── config/
│   │   │           │   └── ConfigManager.java
│   │   │           ├── pages/
│   │   │           │   ├── BasePage.java
│   │   │           │   └── LoginPage.java
│   │   │           └── utils/
│   │   │               └── DriverManager.java
│   │   └── resources/
│   │       ├── config.properties
│   │       └── logback.xml
│   └── test/
│       └── java/
│           └── com/
│               └── qaautomation/
│                   └── tests/
│                       ├── BaseTest.java
│                       └── LoginTest.java
├── logs/
├── reports/
├── screenshots/
├── pom.xml
├── testng.xml
└── README.md
```

## Prerequisites

- Java 11 or higher
- Maven 3.6 or higher
- Chrome, Firefox, or Edge browser installed

## Installation

1. Clone the repository
2. Navigate to the project directory
3. Install dependencies:
   ```bash
   mvn clean install
   ```

## Configuration

1. Update `src/main/resources/config.properties` with your settings:
   ```properties
   base.url=https://demoqa.com
   browser=chrome
   headless=false
   test.username=your_test_username
   test.password=your_test_password
   ```

## Running Tests

### Run all tests
```bash
mvn clean test
```

### Run specific test class
```bash
mvn test -Dtest=LoginTest
```

### Run with specific browser
```bash
mvn test -Dbrowser=firefox
```

### Run in parallel
```bash
mvn test -Dparallel=true
```

### Run with TestNG XML
```bash
mvn test -DsuiteXmlFile=testng.xml
```

### Generate Allure report
```bash
mvn clean test
mvn allure:report
mvn allure:serve
```

## Test Structure

### Page Object Model
- `BasePage.java`: Base page with common WebDriver methods
- `LoginPage.java`: Login page specific methods and elements

### Test Classes
- `BaseTest.java`: Base test class with setup/teardown methods
- `LoginTest.java`: Login functionality test cases

### Utilities
- `DriverManager.java`: WebDriver initialization and management
- `ConfigManager.java`: Configuration management

## Test Annotations

The framework uses TestNG annotations for test organization:

```java
@Test(description = "Test description")
@Story("User Story")
@Severity(SeverityLevel.CRITICAL)
@Description("Detailed test description")
public void testMethod() {
    // Test implementation
}
```

## Reporting

### Allure Reports
- Beautiful HTML reports with test details
- Screenshots on failure
- Test execution timeline
- Environment information

### Console Logging
- Detailed console output
- File-based logging with rotation
- Different log levels for different components

## Best Practices

1. **Page Object Model**: Keep page elements and methods in page classes
2. **Test Data**: Use configuration files for test data
3. **Assertions**: Use descriptive assertion messages
4. **Screenshots**: Automatic screenshots on test failure
5. **Logging**: Comprehensive logging for debugging
6. **Wait Strategies**: Use explicit waits for better reliability
7. **Parallel Execution**: Run tests in parallel for faster execution

## CI/CD Integration

### GitHub Actions Example
```yaml
name: Test Automation
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Set up JDK 11
        uses: actions/setup-java@v2
        with:
          java-version: '11'
      - name: Run tests
        run: mvn clean test
      - name: Generate Allure report
        run: mvn allure:report
      - name: Upload Allure report
        uses: actions/upload-artifact@v2
        with:
          name: allure-report
          path: target/allure-report/
```

## Contributing

1. Follow the existing code structure
2. Add appropriate JavaDoc comments
3. Write tests for new functionality
4. Update documentation as needed
5. Follow Java coding conventions

## Troubleshooting

### Common Issues

1. **WebDriver not found**: Ensure browsers are installed and WebDriverManager can download drivers
2. **Element not found**: Check if locators are correct and elements are present
3. **Test failures**: Check logs in `logs/qa-automation.log` for detailed error information

### Debug Mode
Run tests with debug logging:
```bash
mvn test -Dlog.level=DEBUG
```

## License

This project is licensed under the MIT License. 