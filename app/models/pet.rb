class Pet < ApplicationRecord
    belongs_to :owner
    has_many :appointments
    enum :species, {dog: 0, cat: 1, rabbit: 2, bird: 3, reptile: 4, other: 5}
    validates  :name, presence: true
    validates :species, presence: true
    validates :date_of_birth, presence: true
    validate :validation_date
    validates :weight, presence: true, numericality: {greater_than: 0}
    validates :breed, presence: true
    validates :owner_id, presence: true

    def validation_date
        if date_of_birth > Date.today
        errors.add(:date_of_birth)
        end
    end
    scope :by_species, ->(species) {where(species: species)}
    before_save :capitalize_name
    def capitalize_name
        self.name = name.upcase
    end
end