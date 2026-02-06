"""
Home Page Object - Python Format
Demonstrates that Page Objects can be written in Python as well as Robot Framework format
"""

from robot.libraries.BuiltIn import BuiltIn
from robot.api.deco import keyword


class HomePage:
    """
    Page Object for API Demos Home Page
    Python class-based implementation
    """
    
    def __init__(self):
        self.appium = None
        
    def _get_appium_library(self):
        """Get AppiumLibrary instance"""
        if not self.appium:
            self.appium = BuiltIn().get_library_instance('AppiumLibrary')
        return self.appium
    
    # Locators
    HOME_VIEWS_BUTTON = "accessibility_id=Views"
    HOME_ANIMATION_BUTTON = "accessibility_id=Animation"
    HOME_APP_BUTTON = "accessibility_id=App"
    
    @keyword("Verify Home Page Is Displayed")
    def verify_home_page_is_displayed(self):
        """Verifies that home page is loaded"""
        appium = self._get_appium_library()
        appium.wait_until_page_contains_element(self.HOME_VIEWS_BUTTON, timeout=10)
        appium.page_should_contain_element(self.HOME_VIEWS_BUTTON)
    
    @keyword("Click Views From Python")
    def click_views(self):
        """Clicks on Views button"""
        appium = self._get_appium_library()
        appium.click_element(self.HOME_VIEWS_BUTTON)
        BuiltIn().sleep("1s")
    
    @keyword("Click Animation From Python")
    def click_animation(self):
        """Clicks on Animation button"""
        appium = self._get_appium_library()
        appium.click_element(self.HOME_ANIMATION_BUTTON)
        BuiltIn().sleep("1s")
    
    @keyword("Get Home Views Button Text")
    def get_views_button_text(self):
        """Returns the text of Views button"""
        appium = self._get_appium_library()
        return appium.get_text(self.HOME_VIEWS_BUTTON)
