# BaseEditingBootstrap

[![Gem Version](https://badge.fury.io/rb/base_editing_bootstrap.svg)](https://badge.fury.io/rb/base_editing_bootstrap)

### Active tested on:

* rails: (>=7.1),8.x
* ruby: >=3.1

## Installation

Add this line to your application's Gemfile:

```ruby
gem "base_editing_bootstrap"
```

And then execute:

```bash
$ bundle
```

Or install it yourself as:

```bash
$ gem install base_editing_bootstrap
```

Then run installer:

```bash
$ bundle exec rails g base_editing_bootstrap:install
```

**Si presume quindi che ActiveStorage sia correttamente installato, completo del javascript per il direct upload**

### Upgrade Notes
- From <= 1.13:
  In `app/javascript/controllers/application.js` replace:
  ```js
  import RailsNestedForm from '@stimulus-components/rails-nested-form'
  application.register('nested-form', RailsNestedForm)
  ```
  with:
  ```js
  import NestedForm from 'nested_form_controller';
  application.register('nested-form', NestedForm);
  ```
  in `config/importmap.rb` remove: 
  ```ruby
  pin "@stimulus-components/rails-nested-form"
  ```
  and finaly remove in vendor/javascript the `@stimulus-components/rails-nested-form` downloaded dependencies

### Note for NestedAttributes

Il controller nested attributes viene importato da importmaps dell'engine.
E' necessagio registrare il nuovo controller in app/javascript/application.js

```js
import NestedForm from 'nested_form_controller'; // Mappato con import maps locale
application.register('nested-form', NestedForm); // Utilizzato nell'interfaccia della form.
```

### Generators

Then Install dependency (if you run base_editing_bootstrap:install you are good to go):

```bash

bundle exec rails g pundit:install
```

Aggiungere ad ApplicationController

```ruby
  include Pundit::Authorization
```

Installare bootstrap e questo dipende dal sistema scelto di assets bundling.  
La versione più semplice è attraverso: https://github.com/rails/cssbundling-rails  
Una volta installato basta lanciare bin/rails css:install:bootstrap come da
documentazione e avrete la vostra versione di boostrap installata.

Installare `gem "factory_bot_rails"`

### Initializers

E' possibile configurare BaseEditingBootstrap con alcune impostazioni:

```ruby
  BaseEditingBootstrap.configure do |config|
  ##
  # Controller da cui derivare poi il BaseEditingController da cui derivano 
  # tutti i controller sottostanti
  # @default "ApplicationController"
  # config.inherited_controller = 'ApplicationController'

  ##
  # Configurazione per alterare lo standard di azione post aggiornamento record
  # il default è andare nella pagina di editing del record
  # possibili valori :edit , :index
  # config_accessor :after_success_update_redirect, default: :edit

  ##
  # Configurazione per alterare lo standard di azione post creazione record
  # il default è andare nella pagina di editing del record
  # possibili valori :edit , :index  
  # config_accessor :after_success_create_redirect, default: :edit

end

```

## Usage

Utilizzo per modello base, in questo esempio prendiamo come modello Post come esempio del dummy.

- Creare il Modello ed includere
  ```ruby
   include BaseEditingBootstrap::BaseModel
  ```
- La factory nelle spec deve contenere il trait `with_invalid_attributes` per definire la situazione di dati per record
  non valido. ES:
  ```ruby
  trait :with_invalid_attributes do
   name {nil} # name dovrebbe essere obbligatorio nel modello
  end
  ```
- Creare Controller:
  ```ruby
    class PostsController < BaseEditingController
      ##
      # Configure default sort in the index query.
      # Works like documented in https://activerecord-hackery.github.io/ransack/getting-started/sorting/#sorting-in-the-controller
      # self.default_sorts= ["id"] 

      ##
      # Configure default distinct results in the index query.
      # Works like documented in https://activerecord-hackery.github.io/ransack/going-further/other-notes/#problem-with-distinct-selects
      # self.default_distinct=true

      ##
      # Display action column in the index table.
      # self.display_action_column = true
  
    end
  ```
- Aggiungere la rotta: `resources :posts`
- Creare la policy:
  ```ruby
  class PostPolicy < BaseModelPolicy
  
    def editable_attributes
      [
      :title,
      :description
      ]
    end
    
    def permitted_attributes
      [
      :title,
      :description
      ]
    end
    
    def search_result_fields
      [:title]
    end
  
  end

  ```
- [OPTIONAL] FORM overrides:
  - nel caso si volesse fare override dei campi della form chiamare il generatore:
    ```shell
    rails g base_editing_bootstrap:field_override ModelName field1 field2:type
    ```
  - è possibile customizzare
    - un text help per ogni campo andando ad aggiungere nelle traduzioni la relativa
      traduzione nella posizione: `it.activerecord.attributes.MODEL.FIELD/help_text` oppure `help_text_html` in caso di
      contenuto con html
    - un blocco per l'unità di misura accanto al campo aggiungendo alle traduzioni:
      `it.activerecord.attributes.MODEL.FIELD/unit`

- [OPTIONAL] la medesima cosa è possibile fare con il rendering dei campi
  delle celle della tabella
  ```shell
  rails g base_editing_bootstrap:cell_override ModelName field1 field2:type
  ```
- [OPTIONAL] e per fare il rendering dell'header della tabella della index
  ```shell
  rails g base_editing_bootstrap:header_override ModelName field1 field2:type
  ```  
- [OPTIONAL] Base overrides:  
  E' possibile anche fare un override generico dei campi, sono previsti questi tipi di partial
  legati al tipo di dati:  
  **Cell Field**:
  - created_at => timestamps.html.erb
  - updated_at => timestamps.html.erb
  - Enum => _enum.html.erb
    Per gli enum, le traduzioni dei labels di ogni valore provengono da i18n
    attraverso l'helper: `Utilities::EnumHelper#enum_translation` con variant `:cell_field`
    il quale sfrutta human_attribute_name del modello con 'attributo.enum_value',
    quindi ad esempio per un modello `Post` con enum `categoria` e un enum `importante`, la ricerca nelle traduzioni
    saranno così composte:
    - it.activerecord.attributes.post/categoria.importante_cell_field
    - it.activerecord.attributes.categoria.importante_cell_field
    - it.attributes.importante_cell_field
    - it.activerecord.attributes.post/categoria.importante
    - it.activerecord.attributes.categoria.importante
    - it.attributes.importante => nil
  - default => base.html.erb

  **Form Field**
  - CUSTOM => Nel modello, richiamare il metodo di classe per impostare il partial per lo specifico campo, 
              dal punto di vista del helper per ricercare il partial corretto avverrà poi il normale iter di ricerca 
              fra namespace di classe e namespace di controller per trovare il corretto partial:
      ```ruby
      class MyCustomModel < ApplicationRecord
        include BaseEditingBootstrap::BaseModel
        set_field_to_form_partial :title, :textarea
      end
      ```
      E' anche disponibile un helper per testare la corretta configurazione:
      ```ruby
        it_behaves_like "a model with custom field_to_form_partial", :importo, :currency
      ```
  - Integer => _integer.html.erb
  - Float => _decimal.html.erb
  - Decimal => _decimal.html.erb
  - DateTime => _datetime.html.erb
  - Date => _date.html.erb
  - Boolean => _boolean.html.erb
  - Enum => _enum.html.erb
    Per gli enum, le traduzioni dei labels di ogni valore provengono da i18n
    attraverso l'helper: `Utilities::EnumHelper#enum_translation`" con variante `:form_field`
    il quale sfrutta human_attribute_name del modello con 'attributo.enum_value',
    quindi ad esempio per un modello `Post` con enum `categoria` e un enum `importante`, la ricerca nelle traduzioni
    saranno così composte:
    - it.activerecord.attributes.post/categoria.importante_form_field
    - it.activerecord.attributes.categoria.importante_form_field
    - it.attributes.importante_form_field
    - it.activerecord.attributes.post/categoria.importante
    - it.activerecord.attributes.categoria.importante
    - it.attributes.importante => nil
  - belongs_to => _belongs_to_select.html.erb
    Come si può leggere dal partial, il modello che viene utilizzato come base dati per la collection deve
    avere come metodo `option_label` che deve ritornare la label da utilizzare nelle options.
    Di default questo metodo utilizza il semplice #to_s
    Ha anche un metodo per il valore da utilizzare come chiave, di default viene dedotto dalla reflection
    come anche il nome della classe da utilizzare come sorgente dei dati della collection
  - accept_nested_attributes
    - has_many => _accept_has_many_nested_field.html.erb
      Questo partial renderizza una tabella per i campi associati al modello.  
      Più informazioni nelle note per il [nested attributes](#nested-attributes)
    - has_one => _accept_has_one_nested_field.html.erb
      Questo partial renderizza una nested form che si comporta come una form normale renderizzando i vari campi del
      nested attraverso quanto elencato nella policy dell'oggetto padre.  
  - Default/String => _base.html.erb

    In futuro si prevede di aggiungere automatismi per renderizzare senza
    l'intervento dell'utente dei campi.
- [OPTIONAL] Search Form:  
  Per poter aggiungere una form di ricerca basta aggiungere alla policy
  del modello in questione i campi di ricerca che verranno poi utilizzati da ransack
  per eseguire le ricerche  
  ES:
  ```ruby 
  # file app/policies/post_policy.rb
  #...
  def search_fields
  [:title_i_cont]
  end
  #...
  ```

### Nested Attributes

Il funzionamento si basa completamente sul sistema di NestedAttributes
di [Rails](https://api.rubyonrails.org/classes/ActiveRecord/NestedAttributes/ClassMethods.html)  
Note:

- Nelle policy bisogna definire come campo da editare il nome della relazione/nested_attribute
- Nella policy bisogna inoltre definire per i permitted_attributes anche:
  - nel caso di has_many: `XXXXX_attributes => [Array attributi da editare] + [:id,:_destroy]`
  - nel caso di has_one: `XXXXX_attributes => [Array attributi da editare]`
- Il permitted _destroy vale solamente nel caso in cui si definisca nei nested_attributes che debba essere cancellabile.
- I campi visualizzati del modello sono presi dalla relativa policy.
- viene accettato e gestito il parametro :limit in modo che non sia possibile aggiungere più record di quelli definiti 
  nel modello sia a livello di ActiveRecord che a livello di UI
- è presente un metodo di classe `set_accept_nested_attributes_for_order` 
  che permette di definire l'ordine dei record nested attraverso l'uso di uno scope sulla relazione.

Fai riferimento all'implementazione di esempio del dummy `Company->addresses`

### ReadOnly
E' possibile renderizzare i campi di un modello in sola lettura, andando a ridefinire nella policy
il metodo  `attribute_is_readonly(attribute_name)`.  
Per ogni campo abbiamo la versione NOME_CAMPO_readonly.html.erb che viene renderizzato quando il metodo
precedente restituisce true.  
I nested attributes verranno renderizzati rispetto a quanto definito dal
campo padre.  
La ricerca dei partial avviene nella stessa modalità dei campi sopra definiti.  
Al generator per i campi standard basta aggiungere il parametro `--readonly` per avere la versione NOME_CAMPO_readonly.html.erb:  
```shell
  rails g base_editing_bootstrap:field_override ModelName field1 field2:type --readonly
```

### Hidden Fields
E' possibile renderizzare i campi di un modello in modalità nascosta,
andando a ridefinire nella policy il metodo  `attribute_is_hidden(attribute_name)`.
I campi nascosti verranno renderizzati tutti assieme all'inizio della form.


### Translations

#### Index buttons:  
Per i bottoni della index, è possibile eseguire l'override del testo presente nel bottone.
Leggere la documentazione nel file `app/helpers/base_editing_helper.rb#translate_with_controller_scoped`

#### Per i bottoni delle form(Submit):  
E' possibile tradurre il contenuto del bottone andando ad impostare la traduzione direttamente in yml.
ES:  
Con la class inheritance così composta: Remote < Base < ApplicationRecord < ActiveRecord::Base  
per il bottone dell'oggetto Remote avremo questa ricerca:
1. en.helpers.submit.remote.create
2. en.helpers.submit.base.create
3. en.helpers.submit.create

In caso di oggetto persistente verrà ricercata la chiave finale `update`


## Testing helpers

### Requirements(installed with generators)

```ruby
group :test do
  gem 'rails-controller-testing'
end
```

### Usage

Controllers:

```ruby
require 'rails_helper'
RSpec.describe "ServiceControllers", type: :request do
  it_behaves_like "as logged in user" do
    it_behaves_like "base editing controller", factory: :service
  end
end
```

Per verificare anche l'ordine effettivo del sort di default, usare l'esempio condiviso
`"base editing controller default sort"`. I record vanno creati con le factory in un
ordine diverso da quello atteso; la route `url_for_index` è sovrascrivibile:

```ruby
it_behaves_like "base editing controller default sort" do
  let(:url_for_index) { services_path }
  let(:default_sort_records) { [create(:service, name: "Zulu"), create(:service, name: "Alpha")] }
  let(:expected_default_sort_records) { default_sort_records.reverse }
end
```

Model:

```ruby
require 'rails_helper'
RSpec.describe Service, type: :model do
  it_behaves_like "a base model",
                  ransack_permitted_attributes: %w[created_at id last_status name stack_id updated_at],
                  ransack_permitted_associations: []
end
```

Policy

```ruby
require 'rails_helper'
##
# - check_default_responses default false, to check default responses
#    
#    on true all are true
#    [:show?, true], 
#    [:destroy?, true],
#    [:update?, true],
#    [:create?, true],
#    [:index?, true],
#
#    when hash keys are:
#    - show
#    - destroy
#    - update
#    - create
#    - index
# 
RSpec.describe ServicePolicy, type: :policy do
  it_behaves_like "a standard base model policy", :service, check_default_responses: false
end
```

## Message translations

I messaggi di generati per il flash provengono dal metodo BaseEditingBootstrap::ActionTranslation.human_action_message  
e seguono una logica simile ad human_attribute_name.  
Sono già presenti i messaggi di default, a cui viene passato il nome del modello,  
ma è possibile fare override del messaggio con la classe:

```yaml
LANG:
  activerecord:
    successful:
      messages:
        created: "example %{model}"
        updated:
        destroyed:
        CLASS_NAME:
          created: "customized %{model} created"
    unsuccessful:
      messages:
        created:
        updated: 
```

## Contributing

1. Setup env with:

```shell
docker compose run app spec/dummy/bin/setup
```

2. Start environment with:

```shell
docker compose up
```

### Test di tutte le versioni supportate
```bash
  ./bin/local_ci_matrix.sh
```

### Testare diverse versioni Rails e Ruby

```bash
  ./bin/local_ci_matrix.sh --rails 8.1 --ruby 4.0 --keep-docker-cache
```

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
