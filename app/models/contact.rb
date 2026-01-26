class Contact < ApplicationRecord
	validates :name, presence: true, length: { minimum: 2, maximum: 100 }
	validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
	validates :phone, length: { minimum: 7, maximum: 20 }, allow_blank: true

	before_save :normalize_phone

	scope :alphabetical, -> { order(name: :asc) }
	scope :recent, -> { order(created_at: :desc) }

	private

	def normalize_phone
		self.phone = phone.gsub(/[^0-9+]/, "") if phone.present?
	end
end
