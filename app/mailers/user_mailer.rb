# app/mailers/user_mailer.rb
class UserMailer < ApplicationMailer
  default from: 'admin@example.com'

  def registration_confirmation(user)
    @user = user
    mail(to: @user.email, subject: 'Registration completed')
  end
end