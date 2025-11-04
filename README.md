# LambdaTest Robot Framework Demo

Robot Framework automation tests for LambdaTest eCommerce Playground.

## Prerequisites

- Python 3.8+
- pip

## Setup

1. Clone this repository

2. Install dependencies:
```bash
   pip install -r requirements.txt
```

3. Set up credentials:
```bash
   # Copy the example file
   cp .env.example .env
   
   # Edit .env and add your real credentials
```

## Running Tests

### Run all tests:
```bash
python run_tests.py
```

### Run specific test:
```bash
python run_tests.py login_test.robot
python run_tests.py advanced_login_test.robot
```

### Alternative - Set environment variables manually:

**Windows (PowerShell):**
```powershell
$env:TEST_USERNAME="your_email@example.com"
$env:TEST_PASSWORD="your_password"
robot login_test.robot
```

**macOS/Linux:**
```bash
export TEST_USERNAME="your_email@example.com"
export TEST_PASSWORD="your_password"
robot login_test.robot
```

## Test Cases

### Demo 1: Simple Login Test (login_test.robot)
- Uses only built-in Robot Framework keywords and SeleniumLibrary
- No custom Python keywords
- Shows the four main sections: Settings, Variables, Test Cases, Keywords

### Demo 2: Advanced Login Test (advanced_login_test.robot)
- Demonstrates custom Python keywords via MyKeywords.py
- Shows when to use custom keywords: reusability, complex logic, external integrations

## Project Structure
```
├── .env.example              # Template for credentials
├── .gitignore               
├── README.md                
├── requirements.txt         
├── run_tests.py             # Loads .env and runs tests
├── login_test.robot         # Simple demo (no custom keywords)
├── MyKeywords.py            # Custom Python keywords library
└── advanced_login_test.robot # Advanced demo (uses MyKeywords.py)
```

## Reports

Robot Framework generates three output files after each test run:
- `report.html` - High-level test report
- `log.html` - Detailed execution log
- `output.xml` - Machine-readable results (for CI/CD integration)

## Security Note

**Never commit credentials to version control.** Always use environment variables or `.env` files that are gitignored. The `.env` file is excluded from version control and should contain your real credentials locally only.

## Later: Running on LambdaTest

This repository can be extended to run tests on LambdaTest's cloud platform for cross-browser testing:

**Benefits:**
- Cross-OS and browser coverage
- Parallel execution at scale
- Integration with CI/CD pipelines
- Third-party reporting integrations (Slack, Allure, ReportPortal)

To run on LambdaTest, you would modify the browser capabilities to use LambdaTest's remote WebDriver URL and add your LambdaTest credentials. This enables testing across multiple browser/OS combinations without local setup.

For more details on LambdaTest integration, visit: https://www.lambdatest.com/support/docs/robot-framework-with-selenium/