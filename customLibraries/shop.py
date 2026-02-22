from robot.api.deco import keyword, library
from robot.libraries.BuiltIn import BuiltIn


@library
class Shop:
    def __init__(self):
        self.selLib = BuiltIn().get_library_instance("SeleniumLibrary")

    @keyword
    def hello_world(self):
        print("Hello World!")

    @keyword
    def add_items_to_cart_and_checkouts(self,productList):
        productsTitles=self.selLib.get_webelements('css:.card-title')
        i=1
        for product in productsTitles:
            if product.text in productList:
                self.selLib.click_button("xpath:(//*[@class='card-footer'])["+str(i)+"]/button")
            i=i+1

        self.selLib.click_link("CSS:li.active a")