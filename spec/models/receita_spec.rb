require 'spec_helper'

RSpec.describe Receita do
  describe 'RN1 - Validação e Obrigatoriedade' do
    it 'falha sem nome' do
      item = Receita.new(ingredientes: '{}', preparo: 'Test')
      expect(item.valid?).to be false
      expect(item.errors.keys).to include(:nome)
    end

    it 'falha sem ingredientes' do
      item = Receita.new(nome: 'Test', preparo: 'Test')
      expect(item.valid?).to be false
      expect(item.errors.keys).to include(:ingredientes)
    end

    it 'falha sem preparo' do
      item = Receita.new(nome: 'Test', ingredientes: '{}')
      expect(item.valid?).to be false
      expect(item.errors.keys).to include(:preparo)
    end

    it 'salva corretamente com todos os dados mínimos presentes' do
      item = Receita.new(nome: 'Test', ingredientes: '{}', preparo: 'Test')
      expect(item.valid?).to be true
    end
  end

  describe 'RN2 - Pesquisa de Receitas' do
    before do
      Receita.create(nome: 'Bolo de Milho', descricao: 'Delicioso bolo', ingredientes: '{}', preparo: 'Forno')
      Receita.create(nome: 'Suco de Manga', descricao: 'Bem refrescante', ingredientes: '{}', preparo: 'Bater')
      Receita.create(nome: 'Pizza', descricao: 'Massa com queijo', ingredientes: '{}', preparo: 'Forno lenha')
    end

    it 'recupera receita utilizando parte do nome' do
      resultado = Receita.pesquisar('Manga')
      expect(resultado.count).to eq(1)
      expect(resultado.first.nome).to eq('Suco de Manga')
    end

    it 'recupera receita utilizando parte da descrição' do
      resultado = Receita.pesquisar('queijo')
      expect(resultado.count).to eq(1)
      expect(resultado.first.nome).to eq('Pizza')
    end

    it 'retorna vazio se pesquisar apenas palavras que estão em preparo ou inexistente' do
      resultado = Receita.pesquisar('Forno')
      expect(resultado.count).to eq(0)
    end
  end
end
