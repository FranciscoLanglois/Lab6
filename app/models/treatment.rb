class Treatment < ApplicationRecord
    belongs_to :appointment
    validates :name, presence: true
    validates :administered_at, presence: true
    validates :appointment, presence: true
    validates :dosage, presence: true
    validaetes :notes, presence: true
    validates :medication, presence: true
end