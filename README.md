# 🤖 Appium Demo - Mobile Test Automation Framework

Complete Robot Framework + Appium test automation framework demonstrating **POM**, **BDD**, and **Hybrid Architecture**.

---

## 🎯 Project Overview

This project demonstrates professional mobile test automation using:
- **Robot Framework** for test structure
- **Appium** for mobile automation
- **Page Object Model (POM)** design pattern
- **Behavior-Driven Development (BDD)** with Gherkin syntax
- **Hybrid architecture** with separated locators and step definitions

---

## 📁 Project Structure

```
Appium_demo/
├── test/                          # Test files
│   ├── robot_demo.robot           # Basic test (original)
│   ├── robot_demo_pom.robot       # POM-based test
│   └── robot_demo_bdd.robot       # BDD-style test (Gherkin)
├── pages/                         # Page Objects
│   ├── BasePage.robot             # Common functionality
│   ├── HomePage.robot             # Home page (.robot format)
│   ├── HomePage.py                # Home page (.py format - example)
│   ├── ViewsPage.robot            # Views page
│   └── ControlsPage.robot         # Controls page
├── locators/                      # Element Locators
│   ├── AppConfig.robot            # App configuration
│   ├── HomePageLocators.robot     # Home locators (.robot format)
│   ├── ViewsPageLocators.robot    # Views locators (.robot format)
│   ├── ControlsPageLocators.py    # Controls locators (.py format - example)
│   └── CommonLocators.robot       # Common locators
├── steps/                         # BDD Step Definitions
│   ├── CommonSteps.robot          # Setup/Teardown steps
│   ├── NavigationSteps.robot      # Navigation steps
│   └── InteractionSteps.robot     # UI interaction steps
├── results/                       # Test reports (auto-generated)
├── ApiDemos-debug.apk            # Demo Android app
├── requirements.txt               # Python dependencies
├── run_pom_demo.bat              # POM test runner
├── run_bdd_demo.bat              # BDD test runner
└── start_appium_and_test.bat     # Complete setup script
```

---

## 🚀 Quick Start

### Prerequisites

1. **Python 3.x**
2. **Android Studio** (with emulator)
3. **Appium Server Desktop** or CLI
4. **Java JDK** (bundled with Android Studio)

### Installation

```bash
# Clone the repository
git clone https://github.com/vidyageorge/Appium_demo.git
cd Appium_demo

# Install Python dependencies
pip install -r requirements.txt

# Setup Android SDK path (update in locators/AppConfig.robot if needed)
# Default: C:\Users\<YourName>\AppData\Local\Android\Sdk
```

### Running Tests

#### Option 1: Automated Setup (Recommended)
```bash
# Starts Appium Server and runs BDD tests
.\run_bdd_demo.bat
```

#### Option 2: Manual Steps
```bash
# 1. Start Android Emulator in Android Studio
# 2. Start Appium Server on port 4723
# 3. Run tests:

# Run POM tests
robot --outputdir results test\robot_demo_pom.robot

# Run BDD tests
robot --outputdir results test\robot_demo_bdd.robot

# Run basic tests
robot --outputdir results test\robot_demo.robot
```

---

## 🎯 Three Testing Approaches

### 1. Basic Approach (`robot_demo.robot`)
Traditional Robot Framework test with inline locators and logic.

```robot
*** Test Cases ***
Demo Test
    Click Element    accessibility_id=Views
    Click Element    accessibility_id=Controls
```

### 2. POM Approach (`robot_demo_pom.robot`)
Page Object Model with separated concerns.

```robot
*** Test Cases ***
Demo Test - POM
    Click Views
    Navigate To Controls
    Click Toggle Button
```

### 3. BDD Approach (`robot_demo_bdd.robot`)
Behavior-Driven Development with Gherkin syntax.

```robot
*** Test Cases ***
Scenario: User Can Navigate Through App Screens
    Given I Am On The Home Page
    When I Navigate To Views Screen
    Then I Should See The Views Page
```

---

## 📚 Framework Features

### ✅ Page Object Model (POM)
- Separate page objects for each screen
- Reusable keywords
- Easy maintenance
- Both `.robot` and `.py` formats supported

### ✅ Separated Locators
- All locators in dedicated files
- Single source of truth
- Both `.robot` and `.py` formats
- Easy to update when UI changes

### ✅ BDD with Gherkin
- Given/When/Then syntax
- Business-readable tests
- Separated step definitions
- Scenario Outline for data-driven tests

### ✅ Configuration Management
- Centralized app configuration
- Easy to switch environments
- Configurable Appium server settings

---

## 🎤 Demo Scenarios

### Scenario 1: Navigation Test
```robot
Scenario: User Can Navigate Through App Screens
    Given I Am On The Home Page
    When I Navigate To Views Screen
    Then I Should See The Views Page
```

### Scenario 2: UI Interaction Test
```robot
Scenario: User Can Interact With Toggle Button
    Given I Am On The Home Page
    When I Navigate Through Views To Controls
    And I Should Be Able To Interact With Toggle Button
```

### Scenario 3: Data-Driven Test
```robot
Scenario Outline: User Can Toggle Button Multiple Times
    [Template]    Toggle Button Multiple Times
    2
    3
    4
```

---

## 📊 Test Reports

After running tests, open the generated reports:

```bash
# Open HTML report
start results\report.html

# Open detailed log
start results\log.html
```

Reports include:
- Test statistics (pass/fail)
- Execution time
- Step-by-step logs
- Screenshots (on failure)

---

## 🛠️ Configuration

### Update App Under Test

Edit `locators/AppConfig.robot`:

```robot
${APP_PACKAGE}     your.app.package
${APP_ACTIVITY}    .YourActivity
${APP_PATH}        ${CURDIR}/../your-app.apk
```

### Update Appium Server

```robot
${APPIUM_SERVER}   http://127.0.0.1:4723/wd/hub
```

### Update Android SDK Path

```robot
${ANDROID_SDK}     C:\\Your\\Path\\To\\Android\\Sdk
```

---

## 🎯 Best Practices Demonstrated

1. **Separation of Concerns**
   - Tests → Steps → Pages → Locators

2. **DRY Principle**
   - Reusable keywords and step definitions

3. **Maintainability**
   - Change locator once, updates everywhere

4. **Readability**
   - BDD tests readable by non-technical stakeholders

5. **Flexibility**
   - Support for both .robot and .py formats

6. **Scalability**
   - Clear structure for adding new tests

---

## 📖 Documentation

- `POM_GUIDE.md` - Page Object Model guide
- `BDD_GUIDE.md` - BDD implementation guide
- `POM_WITH_LOCATORS.md` - Complete POM with locators
- `ROBOT_FRAMEWORK_GUIDE.md` - Robot Framework basics
- `locators/README.md` - Locators documentation
- `pages/README.md` - Page objects documentation

---

## 🤝 Contributing

This is a demo project for learning and interviews. Feel free to:
- Fork and experiment
- Add new test scenarios
- Try different locator strategies
- Implement for your own apps

---

## 📝 License

This project is for educational and demonstration purposes.

---

## 👤 Author

**Vidya George**
- GitHub: [@vidyageorge](https://github.com/vidyageorge)

---

## 🎓 Learning Resources

- [Robot Framework Documentation](https://robotframework.org/robotframework/)
- [Appium Documentation](https://appium.io/docs/en/latest/)
- [Robot Framework Appium Library](https://serhatbolsu.github.io/robotframework-appiumlibrary/AppiumLibrary.html)

---

**Star ⭐ this repository if you find it helpful!**
