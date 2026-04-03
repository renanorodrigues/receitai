require 'dotenv/load' if %w[development test].include?(ENV['RACK_ENV'] || 'development')
require_relative 'receitai_bot'

token = ENV['BOT_TOKEN']

if token.nil? || token.empty?
  puts "ERRO: Token do bot não fornecido. Defina a variável de ambiente BOT_TOKEN."
  exit 1
end

bot = ReceitaiBot.new(token)
bot.run
