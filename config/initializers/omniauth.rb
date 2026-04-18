if ENV["GOOGLE_CLIENT_ID"].present? && ENV["GOOGLE_CLIENT_SECRET"].present?
  # configure Google OAuth if credentials present
  Rails.application.config.middleware.use OmniAuth::Builder do
    provider :google_oauth2,
             ENV["GOOGLE_CLIENT_ID"],
             ENV["GOOGLE_CLIENT_SECRET"],
             scope: "email,profile",
             prompt: "select_account",
             access_type: "online"
  end
end

# allow GET and POST for callbacks
OmniAuth.config.allowed_request_methods = %i[post get]
# silence GET warning for omniauth
OmniAuth.config.silence_get_warning = true
