# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Utilities::PageHelper, type: :helper do

  describe "#boolean_to_icon" do
    where(:value, :matcher) do
      [
        [nil, be_blank],
        [true, have_tag("i.bi-check-lg.text-success")],
        [false, have_tag("i.bi-x-lg.text-danger")],
      ]
    end

    with_them do
      it "should " do
        expect(helper.boolean_to_icon(value)).to(matcher)
      end
    end
  end

  describe "#title_new/mod_g" do
    where(:method, :model, :title) do
      [
        [:title_new_g, User, "Nuovo User"], # Traduzione Standard
        [:title_new_g, Role, "Nuovissimo Role"], # Traduzione con override tramite scope modello
        [:title_mod_g, User, "Modifica User"], # Traduzione Standard
        [:title_mod_g, Role, "Modifica Nuovissimo Role"] # Traduzione con override tramite scope modello
      ]
    end

    with_them do
      it "should " do
        expect(helper.send(method, model)).to be == title
      end
    end
  end

  describe "#title_index" do
    where(:method, :model, :title) do
      [
        [:title_index, User, "User"], # Traduzione Standard senza plurale
        [:title_index, Company, "Aziende"], # Traduzione Standard con plurale
        [:title_index, Role, "Titolo dei ruoli"], # Traduzione con override tramite scope modello
      ]
    end

    with_them do
      it "should " do
        expect(helper.send(method, model)).to be == title
      end
    end
  end

  describe "#new_button" do

    it "no options" do
      expect(helper.new_button("root/test")).to have_tag("a.btn.btn-success.btn-sm", with: {href: "root/test"}) do
        with_tag("i.bi-plus-lg")
      end
    end

    it "override options" do
      expect(helper.new_button("root/test", {class: "example"})).to have_tag("a.example", with: {href: "root/test"})
    end

    it "merged options" do
      expect(helper.new_button("root/test", {title: "example"})).to have_tag("a.btn.btn-success.btn-sm",
                                                                             with: {href: "root/test", title: "example"})
    end
  end

  describe "#error_messages_for" do
    let(:user) { build(:user) }

    it "renders the field errors with an icon in a visible feedback container" do
      user.errors.add(:username, "is invalid")
      user.errors.add(:username, "is too short")

      messages = user.errors.full_messages_for(:username).join(",")
      result = helper.error_messages_for(user, :username)

      expect(result).to have_tag("div.invalid-feedback.d-block", text: /#{Regexp.escape(messages)}/)
      expect(result).to have_tag("i.bi-x-circle-fill")
    end

    it "does not render feedback when the field has no errors" do
      expect(helper.error_messages_for(user, :username)).to be_nil
    end
  end

end