Feature: Room bilgisi API ve UI arasında tutarlı olmalı

  Background:
    * def apiBaseUrl = karate.get('apiBaseUrl')
    * def uiBaseUrl  = karate.get('uiBaseUrl')

  Scenario: API'deki ilk oda UI'da da aynı bilgilerle görünmeli

    # 1) API'den ilk oda bilgisini al
    * def room = call read('classpath:api/room-api-get-first-room.feature')
    * print 'Room from API:', room

    # 2) UI'den ilk oda detaylarını al
    * def ui = call read('classpath:ui/room-ui-get-first-room-details.feature')
    * print 'Room from UI:', ui

    # 3) API vs UI karşılaştırması
    Then match ui.uiPriceNumber == room.roomPrice
    And match ui.uiDescription == room.description
