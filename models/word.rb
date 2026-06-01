class Word < ActiveRecord::Base
  FREQUENCIES = %w[Low Mid High].freeze

  validates :spanish, presence: true, uniqueness: { case_sensitive: false }
  validates :frequency, inclusion: { in: FREQUENCIES }, allow_nil: true

  before_save { self.spanish = spanish.strip.downcase }
  before_save { self.date_added ||= Date.today }
end
