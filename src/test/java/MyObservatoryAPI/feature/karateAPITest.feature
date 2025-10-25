Feature: API Automated Testing for weather forecast
  Description: Test response and get relative humidity


  Background:
    * call read('classpath:karate-config.js')
    * def apiRequestURL = requestUrl
    Given url apiRequestURL


  @Demo @ResponseChecking
  Scenario Outline: Test the request response status
    When method get
    Then status <statusCode>

    Examples:
      | statusCode |
      | 200        |

  @Demo @ResponseChecking
  Scenario Outline: Extract the relative humidity (e.g. 60 - 85%) for the day after tomorrow
    When method get
    Then status <statusCode>
    * def theDateAfterTmr = response.weatherForecast[1].forecastDate
    * def minRelativeHumidity = response.weatherForecast[1].forecastMinrh.value
    * def maxRelativeHumidity = response.weatherForecast[1].forecastMaxrh.value
    * print 'Humidity for the day after tomorrow (', theDateAfterTmr, ') is: ', minRelativeHumidity, '% -', maxRelativeHumidity,'%'

    Examples:
      | statusCode |
      | 200        |
