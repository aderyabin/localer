Feature: Localer
Scenario: Disable en locale
  Given a real locales
  Given a config file with:
  """
  Locale:
    en:
      Enabled: false
  """
  When I run checker
  Then the checker should pass

Scenario: Disable case-insensitive EN locale
  Given a real locales
  Given a config file with:
  """
  Locale:
    EN:
      Enabled: false
  """
  When I run checker
  Then the checker should pass

Scenario: Disable en.population
  Given a real locales
  Given a config file with:
  """
  Locale:
    en:
      Exclude:
        - .population.italy
  """
  When I run checker
  Then the checker should returns 2 missing translations:
   | en.countries.france.population |
   | en.population.france |

Scenario: With empty config file
  Given a real locales
  Given a config file with:
  """
  """
  When I run checker
  Then the checker should returns 4 missing translations:
   | ru.population.italy |
   | us.population.italy |
   | en.countries.france.population |
   | en.population.france |

Scenario: Match mixed-case source locale to lowercase exclusion config
  Given a "en" locale file with:
  """
  pt-BR:
    menu:
      show: mostrar
      skip: pular
  """
  Given a config file with:
  """
  Exclude:
    - /^(?![.]menu([.]|\z))/
  Locale:
    pt-br:
      Exclude:
        - .menu.skip
  """
  When I run checker
  Then the checker should returns 3 missing translations:
    | en.menu.show |
    | ru.menu.show |
    | us.menu.show |
