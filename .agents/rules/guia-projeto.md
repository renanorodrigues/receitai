---
trigger: always_on
---

## Objetivo

Esse projeto criado por Renan Oliveira se chamada "Receitai" e tem como propósito de ser uma ferramenta para usar o bot do Telegram para guardar receitas como também possibilitar a pesquisa dos mesmos.


## Stack Tecnológica
- Sinatra 1.4.7 como servidor API
- SQLite como banco de dados
- Ruby como linguagem de programação
- Docker e Docker compose para orquestrar os serviços como containers


## Principais Bibliotecas 
- telegram-bot-ruby para integrar o bot do telegram com o servidor
> Link do repositório: https://github.com/atipugin/telegram-bot-ruby

- rspec para testes unitários
> Link do repositório: https://github.com/rspec/rspec


## Serviços

- Nome: api (servidor API)
Responsável por fazer a intregração com o bot do telegram por meio da gem 'telegram-bot-ruby' e também realizar polling para verificar atualizações no chat para saber quais operações realizar em seguida


## Variáveis de Ambiente

- BOT_TOKEN (Token fornecido pelo Telegram para autenticar com o Bot criado)


## Modelagem de Dados

Nome do banco: Receitai
(Considere para as tabelas abaixo as colunas padrões como chave primária da tabela, created_at e update_at como tipo DateTime para registrar a criação e atualização do registro)

1 - Tabela 'Receitas'
Colunas: 
1.1 - Nome (varchar)
1.2 - Descricao (varchar)
1.3 - ingredientes (json)
1.4 - preparo (varchar)

Exemplo de registro: "Crepioca", "Ovo com tapioca", {item: {nome: "ovo"}, item: {nome: "goma de tapioca"}}, "Bata um ovo com duas colheres de sopa de goma de tapioca"

## Regras de Negócio

RN1 - Uma receita só poderá ser salva com ao menos o nome, ingredientes e o modo de preparo presentes
Dado que o usuário digita todos os dados obrigatórios como o nome, descricao e ingredientes de uma data receita; logo, o bot irá montar o JSON com todos os dados estruturados para realizar a chamada via API, da qual irá persistir em banco com as devidas validações de presença de valores dos atributos

RN2 - A pesquisa de uma receita só poderá ser feita pelo nome ou descrição
Dado que o usuário digita o nome ou a descrição de uma dada receita já salva no banco de dados, então o bot montará o JSON para solicitar a informação via API. Esta realizará a busca via banco de dados pelas colunas nome ou descricao, a depender do que foi fornecido. Caso tenha retorno do match feito no banco, retornará a solicitação para que o bot possa apresentar a resposta ao usuário


## Ordem de construção do projeto

Sempre priorize a escrita de testes unitários antes de implementar o código final, mesmo que este ainda não exista. Seguindo assim a abordagem TDD. Teste, implemente, falha e corrija.