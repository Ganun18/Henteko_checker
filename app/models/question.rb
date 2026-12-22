class Question < ApplicationRecord
    has_many :choices, -> { order(:position) }, dependent: :destroy

    validates :body, presence: true
    validates :position, presence: true, uniqueness: true

    scope :ordered, -> { order(:position)}

    def next
        Question.ordered.where("position > ?", position).first
    end

    def previous
        Question.ordered.where("position < ?", position).last
    end
    
    def first?
        previous.nil?
    end   
    
    def last?
        self.next.nil?
    end
end
