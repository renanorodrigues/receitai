require 'sinatra'
require 'json'
require 'dotenv/load' if %w[development test].include?(ENV['RACK_ENV'] || 'development')
require_relative 'config/database'

# Configure default port
set :port, 4567
set :bind, '0.0.0.0'

post '/api/receitas' do
  content_type :json
  payload = JSON.parse(request.body.read)
  
  receita = Receita.new(
    nome: payload['nome'],
    descricao: payload['descricao'],
    ingredientes: payload['ingredientes'],
    preparo: payload['preparo']
  )

  if receita.valid?
    receita.save
    status 201
    { message: 'Receita criada!', id: receita.id }.to_json
  else
    status 422
    { errors: receita.errors }.to_json
  end
end

get '/api/receitas/search' do
  content_type :json
  termo = params['q']

  resultados = Receita.pesquisar(termo)
  resultados.map do |r|
    { 
      id: r.id, 
      nome: r.nome, 
      descricao: r.descricao, 
      ingredientes: r.ingredientes, 
      preparo: r.preparo 
    }
  end.to_json
end

if ENV['RACK_ENV'] != 'test' && ENV['BOT_TOKEN'] && !ENV['BOT_TOKEN'].empty?
  require_relative 'bot/receitai_bot'
  Thread.new do
    ReceitaiBot.new(ENV['BOT_TOKEN']).run
  end
end
