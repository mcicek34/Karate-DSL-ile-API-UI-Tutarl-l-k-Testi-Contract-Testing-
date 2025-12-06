Feature: Room UI helper

  Background:
    * def uiBaseUrl = karate.get('uiBaseUrl')
    * configure driver = { type: 'chrome' }

  Scenario: Get first room details from UI

    # UI'yi aç
    Given driver uiBaseUrl
    And maximize()
    And waitFor("//div[contains(@class,'room')]")

    # İlk "Book now" butonunun locator'ı
    * def locator = "//a[@class='btn btn-primary'][normalize-space()='Book now'][1]"
    * print 'Using locator:', locator

    # Sayfayı biraz aşağı kaydır (fold altındaki elementler için)
    * driver.script("window.scrollBy(0, 800)")

    And waitFor(locator)
    And click(locator)

    # Fiyatı al (UI string → digits → number)
    And waitFor("//span[@class='fs-2 fw-bold text-primary me-2']//text()[2]")
    * def uiPriceRaw    = text("//span[@class='fs-2 fw-bold text-primary me-2']//text()[2]")
    * def uiPriceDigits = uiPriceRaw.replace(/[^0-9]/g, '')
    * def uiPriceNumber = parseInt(uiPriceDigits)

    # Açıklamayı al
    * def uiDescription = text("//p[contains(text(),'Aenean porttitor mauris sit amet lacinia molestie.')][1]")

    * print 'UI price (raw)        :', uiPriceRaw
    * print 'UI price (number)     :', uiPriceNumber
    * print 'UI description (text) :', uiDescription
