# Changelog
All notable changes to this project will be documented in this file. See [conventional commits](https://www.conventionalcommits.org/) for commit guidelines.

- - -
## 2.1.4 - 2026-12-10
#### Bug Fixes
- Reso possibili non usare la paginazione (#34) - (9d50381) - Marino Bonetti

- - -

## 2.1.3 - 2026-12-10
#### Bug Fixes
- In caso di rails vecchio - (0a4a931) - Marino Bonetti
- Correzione estrapolazione type per modelli non ActiveRecord - (9007315) - Marino Bonetti

- - -

## 2.1.2 - 2026-12-10
#### Bug Fixes
- Change Method to check limits and rendering data from column info - (7368a9e) - Marino Bonetti

- - -

## 2.1.1 - 2026-11-24
#### Refactoring
- Spostamento helper in support per convenienza di altre apps (#33) - (dce0042) - Marino Bonetti

- - -

## 2.1.0 - 2026-11-19
#### Features
- Custom nested attributes order by model (#32) - (42f80ad) - Marino Bonetti

- - -

## 2.0.2 - 2026-10-15
#### Bug Fixes
- Aggiorna la dipendenza di ransack per supportare versioni maggiori (#31) - (014d9bd) - Marino Bonetti
- Order by when distinct==true in ransack (#30) - (d86854a) - Marino Bonetti

- - -

## 2.0.1 - 2026-09-17
#### Bug Fixes
- Correzione limitazione numero sub_elements in nested - (7cc9889) - Marino Bonetti

- - -

## 2.0.0 - 2026-09-16
#### Features
- Titolo Custom nella index - (8b7f76c) - Marino Bonetti
#### Bug Fixes
- <span style="background-color: #d73a49; color: white; padding: 2px 6px; border-radius: 3px; font-weight: bold; font-size: 0.85em;">BREAKING</span>Resolve compatibility problem with ruby-rails and remove Rails 7.0  - (cee57ee) - Marino Bonetti
- Correzione versione - (c497766) - Marino Bonetti

- - -

## 1.16.1 - 2026-07-03
#### Bug Fixes
- Search buttons with full text customizations (#28) - (bfc0a62) - Marino Bonetti

- - -

## 1.16.0 - 2026-06-24
#### Features
- Aggiunta possibilità di customizzare label in checkbox - (9c96ddf) - Marino Bonetti
- Add option to hide fields in form by policy - (ec2a103) - Marino Bonetti
#### Bug Fixes
- Rimossa versione i18n non valida - (8e52029) - Marino Bonetti
- Visualizzazione validazione su file upload - (69223c1) - Marino Bonetti
- Update expectation to use be_a for search instance type - (3cc4acc) - Marino Bonetti
#### Miscellaneous Chores
- Fix Broken cogs configs - (da27444) - Marino Bonetti

- - -

## 1.15.1 - 2026-04-13
#### Bug Fixes
- Correzione pattern per decimali - (08847c0) - Marino Bonetti

- - -

## 1.15.0 - 2026-04-09
#### Features
- Add Read only mode (#25) - (0ba3da2) - Marino Bonetti

- - -

## 1.14.0 - 2026-03-19
#### Features
- Nested elements with limit from rails config (#24) - (f003ce4) - Marino Bonetti
#### Bug Fixes
- Correct nested_form when elements are marked for destruction - (9fd6544) - Marino Bonetti

- - -

## 1.13.0 - 2026-02-03
#### Features
- Form submit button inheritance value - (00b04b1) - Marino Bonetti
- Add customizability on model for form partial (#21) - (b7cead4) - Marino Bonetti
- Add BaseEditingBootstrap::Logging for form selection - (ecded89) - Marino Bonetti
#### Bug Fixes
- Warning escape - (1512271) - Marino Bonetti
- Correct submit text in case of not ActiveRecord - (6b658d4) - Marino Bonetti
#### Refactoring
- Replace `config_accessor` with `mattr_accessor` in BaseEditingBootstrap - (a4c3fb0) - Marino Bonetti
- BsLogging default tagging - (fbd4f2f) - Marino Bonetti
#### Miscellaneous Chores
- Add Ruby 4.0 as a valid version in matrix - (f32795e) - Marino Bonetti

- - -

## 1.12.0 - 2025-12-05
#### Features
- Add Capacity of custom disable action column - (4910fc3) - Marino Bonetti
#### Bug Fixes
- Add ability to override new_button classes - (ba18b10) - Marino Bonetti
#### Documentation
- Update generator example - (445bf2f) - Marino Bonetti
- Update README with ransack sorting, distinct, and action column examples - (5b9728b) - Marino Bonetti
#### Tests
- Add option to define option_label_instance in shared example - (5e7628b) - Marino Bonetti
- Add Check for action columns - (001b0c9) - Marino Bonetti
#### Continuous Integration
- Add Rails 8.1 to Matrix - (455ffc6) - Marino Bonetti
#### Miscellaneous Chores
- Extend rails compatibility - (ef018b0) - Marino Bonetti

- - -

## 1.11.0 - 2025-09-15
#### Bug Fixes
- Simplify gem push command in cog.toml - (ab70061) - Marino Bonetti
#### Features
- Add nested_attributes for has_one - (d76422c) - Marino Bonetti

- - -

## 1.10.0 - 2025-09-12
#### Features
- Automatic Nested attributes - (dad38de) - Marino Bonetti

- - -

## 1.9.0 - 2025-07-30
#### Bug Fixes
- Correct add is-invalid class on relation fields - (21e4a92) - Marino Bonetti
- Correct path generator for namespaced resources - (a4f72c8) - Marino Bonetti
- Migliore formattazione generatore - (1ceda4d) - Marino Bonetti
- Creazione dei nested attributi necessari con belongs to - (564f61b) - Marino Bonetti
- Correct Shared Specs - (1994128) - Marino Bonetti
- Authentication Model configurable (#19) - (cef424f) - Marino Bonetti
- Errore Traduzione di test - (95ff702) - Marino Bonetti
#### Documentation
- Add info on test matrix - (b097a01) - Marino Bonetti
#### Features
- Configurable test controller requests - (327163e) - Marino Bonetti
- In caso di molti attributi struttura multilinea - (21dfe09) - Marino Bonetti
- Add customizable title New and Edit - (d484e23) - Marino Bonetti
- Check model inheritance for partial search (#18) - (14f081f) - Marino Bonetti

- - -

## 1.8.1 - 2025-03-24
#### Bug Fixes
- Correct generator install multiple gems - (73948f5) - Marino Bonetti

- - -

## 1.8.0 - 2025-03-20
#### Bug Fixes
- Correct pass locals datas - (00fd083) - Marino Bonetti
- Don't re-authorize if authorization is already done - (dd756b3) - Marino Bonetti
- Correct path for generator - (a7d9842) - Marino Bonetti
- Search partial with class name and without namespace - (2d08db3) - Marino Bonetti
- Belongs to polymorphic (#17) - (7d736d7) - Marino Bonetti
#### Documentation
- Update documentation - (07dd44d) - Marino Bonetti
- Correct documentation - (6337745) - Marino Bonetti
#### Features
- Aggiunto contenitore per gli errori base - (2f9f309) - Marino Bonetti
- Add layouts for customization - (1bb0201) - Marino Bonetti
- AutoRender text columns to TextArea - (8533b53) - Marino Bonetti
#### Refactoring
- Rename variable to be more logic - (8fa9bbb) - Marino Bonetti
- Rewrite for debugging - (b7a3756) - Marino Bonetti
#### Tests
- Typo - (a1ada44) - Marino Bonetti

- - -

## 1.7.0 - 2025-02-11
#### Bug Fixes
- Add permits of ransack scopes - (5fa26c6) - Marino Bonetti
- Correct set select classes - (a5ef685) - Marino Bonetti
- Boolean_icon with nil value - (211c91f) - Marino Bonetti
- Better expection for spec helper - (65b26ce) - Marino Bonetti
#### Documentation
- Add documentation for help html version - (dbc1c01) - Marino Bonetti
#### Features
- Add HTML helper version in form field help - (f06c438) - Marino Bonetti
- Add Configurable distinct query in controller - (184d772) - Marino Bonetti
#### Tests
- Correct validation for selects - (e4b8016) - Marino Bonetti

- - -

## 1.6.0 - 2025-01-23
#### Features
- Add new test helper for association relation - (15690c7) - Marino Bonetti
#### Tests
- Fix association for order - (9e2bdd4) - Marino Bonetti
- Example order by ransack - (79cccc7) - Marino Bonetti

- - -

## 1.5.1 - 2025-01-22
#### Bug Fixes
- Ricerca template anche con contesto del controller - (ac93a9f) - Marino Bonetti
#### Miscellaneous Chores
- Remove unused files - (0b56f94) - Marino Bonetti

- - -

## 1.5.0 - 2025-01-16
#### Documentation
- Update documentation - (3a29e34) - Marino Bonetti
#### Features
- Render enum in index - (c520cd1) - Marino Bonetti
- Belongs_to Form fields - (6572b9f) - Marino Bonetti
#### Refactoring
- Estrapolazione policy in metodo - (711746b) - Marino Bonetti

- - -

## 1.4.0 - 2025-01-13
#### Bug Fixes
- Correct generator for values - (a83f07a) - Marino Bonetti
#### Features
- Has one attached automatic file_field - (fd32678) - Marino Bonetti

- - -

## 1.3.2 - 2025-01-10
#### Bug Fixes
- Fields in form inside layout - (a2e1d42) - Marino Bonetti

- - -

## 1.3.1 - 2025-01-10
#### Bug Fixes
- Better spec helpers - (0d16364) - Marino Bonetti

- - -

## 1.3.0 - 2025-01-09
#### Documentation
- Aggiunta documentazione per override search field - (ba97155) - Marino Bonetti
#### Features
- Translated Namespaced button (#12) - (7e06c5f) - Marino Bonetti
#### Tests
- Add sub view for dummy posts - (0b25868) - Marino Bonetti

- - -

## 1.2.0 - 2025-01-09
#### Features
- Add new method to get label from search field - (ace5fa0) - Marino Bonetti
#### Tests
- Add Menu for navigation in dummy - (2b2a9a6) - Marino Bonetti

- - -

## 1.1.0 - 2025-01-03
#### Continuous Integration
- Add ruby 3.4 - (5658bb0) - Marino Bonetti
#### Features
- Boolean switch render right side label - (d448ef7) - Marino Bonetti
- Add a new layout container for form_field - (77dec9f) - Marino Bonetti
#### Tests
- Add help text example for enabled - (efd4aff) - Marino Bonetti

- - -

## 1.0.0 - 2024-11-26
#### Bug Fixes
- Remove fixed versions - (f8dc4b8) - Marino Bonetti
- Utilizziamo metodo di kaminari per totale pagine - (4451592) - Marino Bonetti
#### Documentation
- Add debug info for ransack - (e1355ef) - Marino Bonetti
#### Features
- Print header search results - (20fc7be) - Marino Bonetti
#### Miscellaneous Chores
- Rails 8.0 stable in test case - (87aff45) - Marino Bonetti
#### Tests
- Debugging - (663d5e9) - Marino Bonetti

- - -

## 0.16.1 - 2024-11-22
#### Bug Fixes
- Correct case when attribute to print is virtual - (b86e478) - Marino Bonetti
#### Documentation
- Fix documentation - (8be21a5) - Marino Bonetti

- - -

## 0.16.0 - 2024-11-22
#### Features
- Add custom class to check-box forms - (0ff856c) - Marino Bonetti

- - -

## 0.15.0 - 2024-11-11
#### Bug Fixes
- Add Password for in standard fields - (593c8c2) - Marino Bonetti
- Form helper for non ActiveRecords - (9e124de) - Marino Bonetti
- Removed old code - (cbf1cd0) - Marino Bonetti
- Add translations for actionmodel - (3be05ca) - Marino Bonetti
#### Features
- Add debug helper logger for PunditNotAuthorized - (a9b30d6) - Marino Bonetti
- Human action messages (#10) - (63f9de9) - Marino Bonetti
#### Tests
- Add check for human_action_message method - (38af466) - Marino Bonetti
- Better tests messages - (cda150e) - Marino Bonetti

- - -

## 0.14.0 - 2024-10-14
#### Bug Fixes
- Namespaced resources (#7) - (e85f926) - Marino Bonetti
#### Continuous Integration
- Start Enabling Rails 8.0 - (9c66914) - Marino Bonetti
- Fix scaffold generator questions - (0379151) - Marino Bonetti
#### Documentation
- Add more info in spec desc - (82ab3a7) - Marino Bonetti
- Add docs for Development - (616a0ea) - Marino Bonetti
- Add locals form partial - (022eb83) - Marino Bonetti
#### Features
- Boolean field - (8c7d0a2) - Marino Bonetti
- Auto remove input-group for checkboxes - (d5b13d2) - Marino Bonetti
- Add searchable columns - (9ccfb6f) - Marino Bonetti
- Add option to FullDisallowPolicy - (6468967) - Marino Bonetti

- - -

## 0.13.0 - 2024-10-02
#### Bug Fixes
- Correct generator - (c3a5e60) - Marino Bonetti
#### Features
- Rails Matrix versions (#4) - (1deaa4e) - Marino Bonetti

- - -

## 0.12.0 - 2024-10-01
#### Documentation
- Update documentation - (e49af20) - Marino Bonetti
#### Features
- Add Rendering of HelpText - (35ceb69) - Marino Bonetti
#### Miscellaneous Chores
- Fix Ask for otp - (0f4e66b) - Marino Bonetti

- - -

## 0.11.0 - 2024-09-05
#### Features
- Add clear search button - (f989c17) - Marino Bonetti
#### Miscellaneous Chores
- Add ask otp - (51be33d) - Marino Bonetti

- - -

## 0.10.2 - 2024-09-05
#### Bug Fixes
- Force to_s ransackable_attributes - (a5c8cbb) - Marino Bonetti
#### Documentation
- Typo - (2ba91c6) - Marino Bonetti

- - -

## 0.10.1 - 2024-07-25
#### Bug Fixes
- Change from controller_name to controller_path (#3) - (8b123a4) - Jury Ghidinelli

- - -

## 0.10.0 - 2024-06-26
#### Features
- Add sort configuration per controller - (0cca665) - Marino Bonetti
#### Miscellaneous Chores
- Add ignore to assets - (aff4ac6) - Marino Bonetti

- - -

## 0.9.1 - 2024-06-17
#### Bug Fixes
- Change http status check from symbol to number - (1ecd63d) - Marino Bonetti

- - -

## 0.9.0 - 2024-06-16
#### Features
- Change default and docs for show - (f320698) - Marino Bonetti

- - -

## 0.8.0 - 2024-06-12
#### Documentation
- Update Documentation - (1c7c723) - Marino Bonetti
#### Features
- Scaffolding - (34c203c) - Marino Bonetti
#### Miscellaneous Chores
- Remove useless configuration - (30f862d) - Marino Bonetti
- Remove useless configuration - (985af64) - Marino Bonetti
- Add Ruby 3.3 - (ed35587) - Marino Bonetti
- Remove unused file - (eceaa88) - Marino Bonetti
- Fix gemspec info - (73bb7e4) - Marino Bonetti
#### Tests
- Restore Test - (0053349) - Marino Bonetti

- - -

## 0.7.0 - 2024-05-30
#### Bug Fixes
- Generators with enum - (7f25cac) - Marino Bonetti
#### Features
- Add Generator for cell field - (ab0210b) - Marino Bonetti
- Add generator for form field override - (118b998) - Marino Bonetti
- Add distinguishable classes per field - (2e5e797) - Marino Bonetti
#### Tests
- Add Tests to generator - (cd3f40a) - Marino Bonetti

- - -

## 0.6.0 - 2024-05-29
#### Bug Fixes
- Add dependency in generator - (b911b1a) - Marino Bonetti
#### Documentation
- Add documentation for specs - (42a88ca) - Marino Bonetti
#### Features
- Add Capacity to skip un-authorization - (c83c51c) - Marino Bonetti
#### Tests
- Add spec for test env - (b8611d7) - Marino Bonetti

- - -

## 0.5.0 - 2024-05-22
#### Bug Fixes
- Correct initializer commented examples - (ba90fba) - Marino Bonetti
#### Features
- Action for Show enabled - (d364ed3) - Marino Bonetti
- Enums with Integer identified - (4fa9e87) - Marino Bonetti
#### Tests
- Save example_status_persistence_file_path - (235939d) - Marino Bonetti

- - -

## 0.4.2 - 2024-05-08
#### Bug Fixes
- Rename shared example for cluck with apps - (41638f8) - Marino Bonetti

- - -

## 0.4.1 - 2024-04-30
#### Bug Fixes
- Correct pundit shared examples - (2001e08) - Marino Bonetti

- - -

## 0.4.0 - 2024-04-29
#### Bug Fixes
- Add Translations for pagination - (14bbb6f) - Marino Bonetti
- Remove rubygems warnings - (5b0dc6e) - Marino Bonetti
#### Documentation
- Documentation - (a2f93cd) - Marino Bonetti
#### Features
- Prepare new installer - (9189b26) - Marino Bonetti
#### Miscellaneous Chores
- Start initializer as template - (7cc6756) - Marino Bonetti
- Fix versions in gemfile - (5280d4e) - Marino Bonetti
#### Tests
- Create spec for generators - (c7b3210) - Marino Bonetti
- Spec per generator - (bf79a97) - Marino Bonetti
- Add test to policy - (41d6bac) - Marino Bonetti
- Match gem version - (462e72f) - Marino Bonetti

- - -

## 0.3.0 - 2024-04-27
#### Bug Fixes
- Remove files from gem - (660cb3d) - Marino Bonetti
#### Documentation
- Update documentation - (42472ff) - Marino Bonetti
- Add documentation for spec helper - (170dd5a) - Marino Bonetti
#### Features
- Add configurations to change redirect after edit/create - (f8f3048) - Marino Bonetti
#### Refactoring
- Gem dependency organization - (7fb8caf) - Marino Bonetti
- Gem dependency organization - (f997fd9) - Marino Bonetti
#### Tests
- Aggiunta test per controllo redirect post success o update - (4c28e38) - Marino Bonetti
- Add Seed for generating multiple post in dummy - (bcbe986) - Marino Bonetti

- - -

## 0.2.0 - 2024-04-23
#### Documentation
- Add documntation for installation - (b528daa) - Marino Bonetti
- Fix documentation - (28e2e0b) - Marino Bonetti
#### Features
- Add Automatic Enum editing - (aab85a5) - Marino Bonetti
#### Miscellaneous Chores
- Remove code - (e07516a) - Marino Bonetti
- Fix Cog hooks - (2045412) - Marino Bonetti
#### Refactoring
- Rewrite helpers for base request editing - (1a08528) - Marino Bonetti
#### Tests
- Add test for enum helper - (4f48b48) - Marino Bonetti

- - -

## 0.1.4 - 2024-04-21
#### Miscellaneous Chores
- Fix Cog hooks - (ebd2d77) - Marino Bonetti
- Fix Version read - (ead56ca) - Marino Bonetti

- - -

## 0.1.3 - 2024-04-21
#### Miscellaneous Chores
- Set Version - (2c384f4) - Marino Bonetti

- - -

## 0.1.2 - 2024-04-21
#### Continuous Integration
- Test - (b05a41b) - Marino Bonetti
- Assets precompile - (036f22e) - Marino Bonetti
- Assets precompile - (e8e44ea) - Marino Bonetti
- Assets precompile - (1e3f959) - Marino Bonetti
#### Documentation
- Documentation form search form - (346da14) - Marino Bonetti
- Typo - (b83e829) - Marino Bonetti
#### Miscellaneous Chores
- Upgrade CHANGELOG.md - (3004ebd) - Marino Bonetti
- Prepare to push - (4a94d82) - Marino Bonetti
- Add cog cfg - (636b3ee) - Marino Bonetti
- Correct Ruby Ver Dependency - (0a05fba) - Marino Bonetti
- Add lost Dockerfile - (1318ee0) - Marino Bonetti
- Completa predisposizione gemma per iniziare lo sviluppo - (d83204c) - Marino Bonetti
#### Refactoring
- Rename fields - (b43d8f1) - Marino Bonetti
#### Tests
- Add Spec to search fields - (6822edb) - Marino Bonetti


