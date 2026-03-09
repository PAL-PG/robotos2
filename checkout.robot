*** Settings ***

Library    Selenium2Library
Library    Collections
Resource    LoginKeywords.robot


*** Test Cases ***

Termek oldal megnyitasa nev alapjan
    Login with standard user
    ${nev_a_listaban}=    Get Text    class:inventory_item_name
    Click Element    class:inventory_item_name
    ${nev_a_termeklap_on}=    Get Text    class:inventory_details_name
    Should Be Equal    ${nev_a_listaban}    ${nev_a_termeklap_on}
    Sleep    2s
    Close Browser

Termek oldal megnyitasa kep alapjan
    Login with standard user
    Click Element    class:inventory_item_img
    Element Should Be Visible    class:inventory_details_img
    Sleep    2s
    Close Browser

Termek informaciok ellenorzese
    Login with standard user
    ${nev_lista}=    Get Text    class:inventory_item_name
    ${ar_lista}=     Get Text    class:inventory_item_price
    Click Element    class:inventory_item_name
    # Megnezzuk ugyanaz-e a nev es az ar
    Element Text Should Be    class:inventory_details_name    ${nev_lista}
    Element Text Should Be    class:inventory_details_price    ${ar_lista}
    # Megjelenik-e a leiras es a kep
    Element Should Be Visible    class:inventory_details_desc
    Element Should Be Visible    class:inventory_details_img
    Sleep    2s
    Close Browser

Vissza navigacio
    Login with standard user
    Click Element    class:inventory_item_name
    Click Button    id:back-to-products
    Element Should Be Visible    class:title
    Sleep    2s
    Close Browser

Checkout ures mezok ellenorzese
    Login with standard user
    Click Element    class:shopping_cart_link
    Click Button    id:checkout
    # Minden ures
    Click Button    id:continue
    Element Should Be Visible    class:error-message-container
    # Csak nev ures
    Reload Page
    Input Text    id:last-name    Kovacs
    Input Text    id:postal-code    1234
    Click Button    id:continue
    Element Should Contain    class:error-message-container    First Name is required
    Sleep    2s
    Close Browser

Checkout ervenytelen adatok
    Login with standard user
    Click Element    class:shopping_cart_link
    Click Button    id:checkout
    # Tul hosszu nev
    ${long_name}=    Evaluate    "A" * 100
    Input Text    id:first-name    ${long_name}
    Input Text    id:last-name    Teszt
    Input Text    id:postal-code    1111
    Click Button    id:continue
    

Checkout ervenytelen adatok2
    Login with standard user
    Click Element    class:shopping_cart_link
    Click Button    id:checkout
    # Specialis karakterek
    Reload Page
    Input Text    id:first-name    @#$%
    Input Text    id:last-name    12345
    Input Text    id:postal-code    abc
    Click Button    id:continue
    Sleep    2s
    Close Browser

Checkout megszakitasa
    Login with standard user
    Click Element    class:shopping_cart_link
    Click Button    id:checkout
    Click Button    id:cancel
    # Visszajott-e a kosarba
    Element Should Be Visible    class:title
    Element Text Should Be    class:title    Your Cart
    Sleep    2s
    Close Browser

Sikeres checkout
    Login with standard user
    Click Element    class:shopping_cart_link
    Click Button    id:checkout
    Input Text    id:first-name    Janos
    Input Text    id:last-name    Vitez
    Input Text    id:postal-code    5555
    Click Button    id:continue
    Click Button    id:finish
    Element Text Should Be    class:complete-header    Thank you for your order!
    Sleep    2s
    Close Browser


*** Keywords ***
Get All products
    ${products}=    Create List
    ${product_elements}=    Get WebElements    class:inventory_item_name
    FOR    ${element}    IN    @{product_elements}
        ${product_name}=    Get Text    ${element}
        Append To List    ${products}    ${product_name}
    END
    RETURN    ${products}

Verify Z to A sorting
    [Arguments]    ${product_names}
    ${length}=    Get Length    ${product_names}
    FOR    ${i}    IN RANGE    0    ${length}-1
        ${current}=    Get From List    ${product_names}    ${i}
        ${next}=    Get From List    ${product_names}    ${i + 1}
        Should Be True    '${current}' >= '${next}'    Product not in to A order ${current} < ${next}
    END

Veryfy A to Z sorting
    [Arguments]    ${product_names}
    ${length}=    Get Length    ${product_names}
    FOR    ${i}    IN RANGE    0    ${length}-1
        ${current}=    Get From List    ${product_names}    ${i}
        ${next}=    Get From List    ${product_names}    ${i + 1}
        Should Be True    '${current}' <= '${next}'    Product not in to Z order ${current} > ${next}
    END