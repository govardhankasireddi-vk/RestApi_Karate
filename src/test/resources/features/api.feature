
Feature: This Feature is for karate framework

  Background:
    * url 'https://reqres.in'
    * def header = { x-api-key: 'reqres-free-v1', 'Content-Type': 'application/json' }
    * def req = {email: 'eve.holt@reqres.in', password: 'cityslicka'}
    * def user =
    """
  {
  "name": "morphous",
  "job": "leader",
  "new":"param"
  }
  """

  Scenario: This scenario is to test the reqres api
  karate.log('Config file loaded, url1 is:', config.url1);
    * print 'URL1 from config is:', url1
    Given url url1
    And headers header
    And request req
    When method POST
    Then status 200
    * print response
    * eval java.lang.System.out.println ( "Successfully logged in" +  " " + response.token)
    And match response == { 'token': 'QpwL5tke4Pnpja7X4' }


  Scenario: This scenario is to test the reqres api users
    Given path '/api/users'
    And headers header
    And request user
    * set user.id = 468
    When method POST
    Then status 201
    * print response
#    * eval java.lang.System.out.println ("Successfully logged in" +  " " + response.token)

  Scenario: This scenario is to test by getting the data from json file
    Given path '/api/users'
    And headers header
    * def folder = read('userData.json')
    And request folder
    * set folder.id = 470
    When method POST
    Then status 201
    * print response

  Scenario: This scenario is to set the json path

    * set jsonObject

    |path| value | 1 |
    | id.emp1[0].a1 | 48   | 50 |
    | id.emp1[0].a2 | 482  | 503 |
    | id.emp2[1].a1 | 8    | 50  |
    | id.emp2[1].a2 | 48   | 503 |

    * print jsonObject

  Scenario: This scenario is to set the json path with faker data

    * def datafaker = Java.type("net.datafaker.Faker")
    * def datafakerobj = new datafaker()
    * def  value = datafakerobj.number().digits(3)

    * set jsonObject

      |path| 0 | 1 |
      | id.emp1[0].a1 | value| value |
      | id.emp1[0].a2 | 482  | 503 |
      | id.emp2[1].a1 | 8    | 50  |
      | id.emp2[1].a2 | 48   | 503 |

    * print jsonObject


  Scenario: This scenario is to set the json path with faker data

    * def datafaker = Java.type("utilities.RandomGenerator")

    * def  value = datafaker.getnum(3)

    * set jsonObject

      |path| 0 | 1 |
      | id.a1 | value| value |

    * print jsonObject

    Scenario Outline:  This scenario is to verify the data driven testing

      * def jsonobj =
      """
      {
      "name" : <fname>,
      "id" : <id>
      }
      """
      * print jsonobj

      Examples:
      | fname | id |
      |   "vk"  | "007"   |

      Scenario: Fuzzy matches

        * def json =

        """
        {
        "id" : 123,
        "name" : "vk"
        }
        """

        * match json.id == '#number'