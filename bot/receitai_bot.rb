require 'telegram/bot'
require 'net/http'
require 'uri'
require 'json'

class ReceitaiBot
  def initialize(token)
    @token = token
    # A API é acessada pela variável de ambiente (ou localhost padrão)
    @api_host = ENV['API_HOST'] || "http://localhost:4567"
  end

  def run
    puts "Iniciando o Bot..."
    Telegram::Bot::Client.run(@token) do |bot|
      bot.listen do |message|
        next unless message.text
        
        case message.text
        when '/start'
          texto = "Bem vindo ao Receitai!\n\n"
          texto += "Comandos:\n"
          texto += "/salvar Nome | Descrição | Ingrediente 1, Ingrediente 2 | Preparo\n"
          texto += "/pesquisar termo"
          bot.api.send_message(chat_id: message.chat.id, text: texto)
        when /^\/salvar (.*)/i
          handle_salvar(bot, message, $1)
        when /^\/pesquisar (.*)/i
          handle_pesquisar(bot, message, $1)
        else
          bot.api.send_message(chat_id: message.chat.id, text: "Comando não reconhecido. Use /start para ver os formatos adequados.")
        end
      end
    end
  end

  private

  def handle_salvar(bot, message, text)
    partes = text.split('|').map(&:strip)
    if partes.length < 4
      bot.api.send_message(chat_id: message.chat.id, text: "Formato incorreto.\n\nUse: /salvar Nome | Descricao | Ingredientes separados por virgula | Preparo")
      return
    end

    nome = partes[0]
    descricao = partes[1]
    ingredientes_raw = partes[2].split(',').map(&:strip)
    preparo = partes[3]

    # Constroi os ingredientes em JSON em conformidade com o exemplo da documentacao
    ingredientes_json = ingredientes_raw.map { |i| { item: { nome: i } } }

    uri = URI("#{@api_host}/api/receitas")
    req = Net::HTTP::Post.new(uri, 'Content-Type' => 'application/json')
    req.body = {
      nome: nome,
      descricao: descricao,
      ingredientes: ingredientes_json.to_json,
      preparo: preparo
    }.to_json

    begin
      res = Net::HTTP.start(uri.host, uri.port) { |http| http.request(req) }
      if res.code == '201'
        bot.api.send_message(chat_id: message.chat.id, text: "Receita *#{nome}* salva com sucesso!", parse_mode: 'Markdown')
      else
        bot.api.send_message(chat_id: message.chat.id, text: "Erro ao salvar a receita. Verifique os dados fornecidos. API respondeu: #{res.code}")
      end
    rescue => e
      bot.api.send_message(chat_id: message.chat.id, text: "A API ainda não está acessível ou houve um erro: #{e.message}")
    end
  end

  def handle_pesquisar(bot, message, termo)
    uri = URI("#{@api_host}/api/receitas/search?q=#{URI.encode_www_form_component(termo)}")
    begin
      res = Net::HTTP.get_response(uri)
      if res.code == '200'
        resultados = JSON.parse(res.body)
        if resultados.empty?
          bot.api.send_message(chat_id: message.chat.id, text: "Nenhuma receita foi encontrada para '#{termo}'.")
        else
          texto = "Encontrei #{resultados.size} receita(s):\n\n"
          resultados.each do |r|
            texto << "🍲 *#{r['nome']}*\n"
            texto << "📝 #{r['descricao']}\n\n"
          end
          bot.api.send_message(chat_id: message.chat.id, text: texto, parse_mode: 'Markdown')
        end
      else
        bot.api.send_message(chat_id: message.chat.id, text: "Erro ao pesquisar na API (Código: #{res.code}).")
      end
    rescue => e
      bot.api.send_message(chat_id: message.chat.id, text: "Falha de comunicação com a API: #{e.message}")
    end
  end
end
