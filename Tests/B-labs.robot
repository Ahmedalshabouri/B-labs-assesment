*** Settings ***
Library    SeleniumLibrary



*** Variables ***


*** Test Cases ***
Wait time
    set selenium speed      0.2
    set selenium timeout    10s

Open BTech website
    Open Browser    https://btech.com/en/    chrome
    maximize browser window
    Wait Until Page Contains Element    //*[@id="search"]  15s

Add text to the search box
    Wait Until Element Is Visible     //*[@id="search"]   10s
    Clear Element Text                //*[@id="search"]
    Input Text                         //*[@id="search"]  iPhone 16

Click on search icon
    Click Button                     //*[@id="search_mini_form"]/div[2]/button


Click on the second search element
    wait until page contains element    //*[@id="product_view_1"]/a
    Click Element                       //*[@id="product_view_1"]/a

Make sure the image is present and visible
    Wait Until Page Contains Element    //*[@id="MagicZoomPlusImage-product-407882"]/figure/img    15s
    Wait Until Element Is Visible       //*[@id="MagicZoomPlusImage-product-407882"]/figure/img    15s
    Element Should Be Visible           //*[@id="MagicZoomPlusImage-product-407882"]/figure/img

Click on Add to Cart
    click element                       //*[@id="product-addtocart-button"]

Click on Go to cart
    wait until page contains element    //*[@class="btn-common btn-regular medium super go-to-cart-btn"]
    click element                       //*[@class="btn-common btn-regular medium super go-to-cart-btn"]
