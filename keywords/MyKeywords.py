from selenium.webdriver.common.by import By
from robot.api.deco import keyword

class MyKeywords:

    @keyword("Login With Credentials")
    def login_with_credentials(self, username, password):
        # Using the SeleniumLibrary's driver via BuiltIn
        from robot.libraries.BuiltIn import BuiltIn
        selib = BuiltIn().get_library_instance("SeleniumLibrary")
        
        # Wait for element to be visible
        selib.wait_until_element_is_visible("name:email", timeout=10)
        selib.input_text("name:email", username)
        selib.input_text("name:password", password)
        selib.click_element("xpath://input[@value='Login']")
        
