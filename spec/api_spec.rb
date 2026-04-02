require 'spec_helper'
require_relative '../app'

RSpec.describe 'Receita API' do
  include Rack::Test::Methods

  def app
    Sinatra::Application
  end

  describe 'POST /api/receitas' do
    it 'cria receita com dados validos' do
      payload = { nome: 'Ovo frito', ingredientes: '{"item": "ovo"}', preparo: 'Fritar na panela' }
      post '/api/receitas', payload.to_json, { 'CONTENT_TYPE' => 'application/json' }
      
      expect(last_response.status).to eq(201)
      expect(Receita.count).to eq(1)
    end

    it 'falha e retorna erros com falta de preparo' do
      payload = { nome: 'Ovo frito', ingredientes: '{"item": "ovo"}' }
      post '/api/receitas', payload.to_json, { 'CONTENT_TYPE' => 'application/json' }

      expect(last_response.status).to eq(422)
      expect(last_response.body).to include('preparo')
    end
  end

  describe 'GET /api/receitas/search' do
    before do
      Receita.create(nome: 'Arroz branco', descricao: 'O básico', ingredientes: '{}', preparo: 'Ferver')
      Receita.create(nome: 'Feijao', descricao: 'Gostoso', ingredientes: '{}', preparo: 'Ferver')
    end

    it 'retorna uma lista de receitas combinando termo' do
      get '/api/receitas/search', { q: 'Arroz' }
      expect(last_response).to be_ok
      
      json = JSON.parse(last_response.body)
      expect(json.count).to eq(1)
      expect(json.first['nome']).to eq('Arroz branco')
    end
  end
end
