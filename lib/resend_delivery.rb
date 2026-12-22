# frozen_string_literal: true

require "net/http"
require "json"

# Método de entrega do ActionMailer que envia pela API HTTPS do Resend
# (https://api.resend.com/emails), registrado como :resend em
# config/initializers/resend_delivery.rb e selecionado em produção
# quando RESEND_API_KEY está presente.
#
# Por que existe: o tier gratuito do Render bloqueia as portas de saída
# SMTP (25/465/587), então o delivery_method :smtp do production.rb não
# entrega nada na demonstração pública; a API HTTPS do Resend passa.
#
# Por que NÃO levanta em erro da API: na demonstração, o e-mail é um
# aviso secundário — o fluxo do visitante (baixar o relatório pela tela)
# não depende dele — e o remetente de teste do Resend, sem domínio
# verificado, recusa qualquer destinatário que não seja o dono da
# conta. Se a recusa levantasse exceção, ela atravessaria o rescue do
# GenerateReportJob e marcaria como "failed" um relatório que foi
# gerado com sucesso — estado infiel. A falha fica registrada no log e
# o estado do produto continua dizendo a verdade.
class ResendDelivery
  def initialize(settings = {})
    @api_key = settings[:api_key] || ENV["RESEND_API_KEY"]
  end

  def deliver!(mail)
    payload = {
      from: from_value(mail),
      to: Array(mail.to),
      subject: mail.subject.to_s
    }
    payload[:cc] = Array(mail.cc) if mail.cc.present?
    payload[:bcc] = Array(mail.bcc) if mail.bcc.present?

    if mail.multipart?
      html = mail.html_part&.body&.decoded
      text = mail.text_part&.body&.decoded
      payload[:html] = html if html.present?
      payload[:text] = text if text.present?
    elsif mail.mime_type == "text/html"
      payload[:html] = mail.body.decoded
    else
      payload[:text] = mail.body.decoded
    end

    response = post_email(payload)
    unless response.is_a?(Net::HTTPSuccess)
      Rails.logger.error("[resend] entrega recusada: HTTP #{response.code} #{response.body}")
    end
    true
  rescue => e
    Rails.logger.error("[resend] falha de entrega: #{e.class}: #{e.message}")
    true
  end

  private

  def from_value(mail)
    formatted = mail[:from]&.formatted&.first
    formatted.presence || mail.from&.first
  end

  def post_email(payload)
    uri = URI("https://api.resend.com/emails")
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true
    http.open_timeout = 5
    http.read_timeout = 10
    request = Net::HTTP::Post.new(uri)
    request["Authorization"] = "Bearer #{@api_key}"
    request["Content-Type"] = "application/json"
    request.body = JSON.generate(payload)
    http.request(request)
  end
end
