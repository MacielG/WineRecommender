# frozen_string_literal: true

# Registra o método de entrega :resend do ActionMailer (API HTTPS do
# Resend — ver lib/resend_delivery.rb). O registro é inerte em todos os
# ambientes: quem escolhe o método é a configuração de cada ambiente
# (production.rb só usa :resend quando RESEND_API_KEY está presente;
# teste segue em :test e desenvolvimento em :letter_opener).
require Rails.root.join("lib/resend_delivery").to_s

ActionMailer::Base.add_delivery_method :resend, ResendDelivery
