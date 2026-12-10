# frozen_string_literal: true

require 'rails_helper'

module BaseEditingBootstrap
  RSpec.describe Searches::Base do
    let(:user) { create(:user) }

    let(:simulated_list) {
      # Utilizziamo un modello a caso per testare con un active record relation reale
      create_list([
                    :user,
                    :post,
                  ].sample, 5)
    }
    let(:model_klass) {
      simulated_list.first.class
    }

    let(:search_params) { {} }
    let(:scope) { model_klass.all }
    subject(:instance) {
      Searches::Base.new(scope, user, **search_params)
    }

    it "correct initialization" do
      is_expected.to have_attributes(
                       model_klass: model_klass,
                       params: {page: nil},
                       user: user,
                       scope: scope,
                       sorts: ["id"],
                       distinct: true
                     )
    end
    context "with params" do
      let(:search_params) { {params: {page: 2}} }
      it do
        is_expected.to have_attributes(
                         params: {page: 2},
                       )
      end
    end
    it { is_expected.not_to be_persisted }

    describe "ransack" do
      subject(:query) { instance.ransack_query }
      it {
        expect(scope).to receive(:ransack).with(nil, auth_object: user).and_call_original
        query
      }

      context "with query" do
        let(:search_params) { {params: {q: {name_eq: "ciao"}}} }
        it {
          expect(scope).to receive(:ransack).with({name_eq: "ciao"}, auth_object: user).and_call_original
          query
        }
      end
    end

    describe "results" do
      subject(:query) { instance.results }

      where(:search_params, :page_received, :distinct_received) do
        [
          [{}, nil, true],
          [{params: {page: 12}}, 12, true],
          [{distinct: false}, nil, false],
        ]
      end

      with_them do
        it "with search_params:#{params[:search_params]}" do
          double_res = double("result", to_sql: "for debug purposes")
          ransack_double = double("ransack_instance")
          expect(instance).to receive(:ransack_query).and_return(ransack_double)
          allow(ransack_double).to receive_message_chain(:sorts).and_return([])
          expect(ransack_double).to receive_message_chain(:sorts=).with(["id"])
          expect(ransack_double).to receive_message_chain(:result).with(distinct: distinct_received).and_return(double_res)
          expect(double_res).to receive(:page).with(page_received).and_return(double_res)
          query
        end
      end

      context "with distinct and a joined sort" do
        let(:simulated_list) do
          [
            create(:post, title: "Post Z", user: create(:user, username: "zzz")),
            create(:post, title: "Post A", user: create(:user, username: "aaa")),
          ]
        end
        let(:search_params) { {params: {q: {s: "user_username asc"}}} }

        it "adds the joined ordered column to the select list" do
          expect(query.to_sql).to include('SELECT DISTINCT')
          expect(query.to_sql).to include('"posts".*')
          expect(query.to_sql).to include('"users"."username"')
          expect(query.to_sql).to include('ORDER BY "users"."username" ASC')
        end
      end

      context "with a default sort that is not ransortable" do
        let(:simulated_list) { [create(:user)] }

        it "does not try to resolve its attribute" do
          expect { query.to_sql }.not_to raise_error
        end
      end
    end

    context "skipping pagination" do
      let(:search_params) { {params: {q: {s: "id asc"}, page: 12}} }

      it "does not call page" do
        instance.limitless_results!
        expect(instance.results.limit_value).to be_nil
      end
    end

    it "#search_fields" do
      expect(Pundit).to receive(:policy).with(user, model_klass).and_return(
        instance_double("BaseModelPolicy", search_fields: [:nome_casuale])
      )
      expect(instance.search_fields).to include(an_instance_of(Searches::Field).and(have_attributes(search_base: instance, name: :nome_casuale)))
    end

    it "#search_result_fields" do
      expect(Pundit).to receive(:policy).with(user, model_klass).and_return(
        instance_double("BaseModelPolicy", search_result_fields: [1])
      )
      expect(instance.search_result_fields).to be == [1]
    end

    it "#sortable?" do
      expect(Pundit).to receive(:policy).with(user, model_klass).exactly(2).times.and_return(
        instance_double("BaseModelPolicy", sortable_search_result_fields: [:title])
      )
      expect(instance.sortable?(:title)).to be_truthy
      expect(instance.sortable?(:desc)).to be_falsey
    end
  end
end
