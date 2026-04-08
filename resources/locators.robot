*** Variables ***
${INPUT_USER}           id:user-name
${INPUT_PASSWORD}       id:password
${BTN_LOGIN}            id:login-button
${TXT_PRODUCTS}         xpath=//span[text()='Products']
${ERROR_MESSAGE}        xpath=//h3[@data-test='error']

${BTN_ADD_BACKPACK}     id:add-to-cart-sauce-labs-backpack
${BTN_CART}             class=shopping_cart_link
${PRODUCT_IN_CART}      xpath=//div[text()='Sauce Labs Backpack']

${BTN_CHECKOUT}         id=checkout
${INPUT_FIRSTNAME}      id=first-name
${INPUT_LASTNAME}       id=last-name
${INPUT_POSTAL}         id=postal-code
${BTN_CONTINUE}         id=continue
${BTN_FINISH}           id=finish

${TXT_OVERVIEW}         xpath=//span[text()='Checkout: Overview']
${TXT_COMPLETE_HEADER}  class=complete-header
${TXT_COMPLETE_TEXT}    xpath=//h2[@class='complete-header']