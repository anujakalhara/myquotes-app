class User < ApplicationRecord
    has_secure_password
    has_many :quotes, dependent: :destroy

    #validate name email and password , all of these mandatory
    validates :first_name, presence: true
    validates :last_name, presence: true
    validates :email, presence: true, uniqueness: true
    validates :password, presence: true, allow_nil:true
end
