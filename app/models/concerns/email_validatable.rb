require "mail"

module EmailValidatable
  extend ActiveSupport::Concern

  class EmailValidator < ActiveModel::EachValidator
    def validate_each(record, attribute, value)
      return if value.blank?
      value.to_s.split(",").map(&:strip).each do |email|
        begin
          parsed = Mail::Address.new(email)
          unless parsed.address == email && parsed.domain && parsed.local
            raise Mail::Field::ParseError
          end
        rescue Mail::Field::ParseError
          record.errors.add(attribute, "#{email} is not a valid email")
        end
      end
    end
  end
end
