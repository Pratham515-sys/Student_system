class Student < ApplicationRecord
  before_validation :normalize_identifiers

  validates :roll_no, :name, :course, presence: true
  validates :roll_no, uniqueness: { case_sensitive: false }
  validates :email, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :status, inclusion: { in: %w[active inactive graduated] }
  validates :age, numericality: { only_integer: true, in: 1..120 }, allow_nil: true

  private

  def normalize_identifiers
    self.roll_no = roll_no.to_s.strip.upcase.presence
    self.email = email.to_s.strip.downcase.presence
  end
end
