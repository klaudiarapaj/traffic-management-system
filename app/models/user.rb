class User < ApplicationRecord
  # provide password helpers
  has_secure_password
  
  # user vehicles
  has_many :vehicles, dependent: :destroy
  
  # basic validations
  validates :email, presence: true, uniqueness: true
  validates :name, presence: true
  validates :surname, presence: true
  
  # role can be 'individual' or 'administrator'
  
  # return full name
  def full_name
    "#{name} #{surname}"
  end

  # return initials
  def initials
    [name.to_s[0], surname.to_s[0]].join.upcase
  end

  # find or create user from omniauth data
  def self.from_omniauth(auth)
    provider = auth.provider
    uid = auth.uid
    info = auth.info || OpenStruct.new
    email = info.email.presence

    # 1. Existing SSO user: find by provider + uid -> sign in
    user = find_by(provider: provider, uid: uid)
    return user if user

    # 2. User exists with this email -> link account and sign in
    if email.present?
      user = find_by(email: email)
      if user
        user.update!(provider: provider, uid: uid)
        return user
      end
    end

    # 3. New user: create from OmniAuth data
    user = new(provider: provider, uid: uid)
    user.email = email
    user.name = info.first_name.presence if info.respond_to?(:first_name)
    user.name ||= info.name.to_s.split(" ").first.presence if user.name.blank? && info.respond_to?(:name)
    user.surname = info.last_name.presence if info.respond_to?(:last_name)
    user.surname ||= info.name.to_s.split(" ")[1..].join(" ").presence if user.surname.blank? && info.respond_to?(:name)
    user.role = "individual"

    if user.password_digest.blank?
      random_password = SecureRandom.hex(16)
      user.password = random_password
      user.password_confirmation = random_password
    end

    user.save!
    user
  end
end
