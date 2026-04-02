FROM ruby:3.0

RUN apt-get update -qq && apt-get install -y build-essential libsqlite3-dev

WORKDIR /app

COPY Gemfile Gemfile.lock* ./
RUN bundle install

COPY . .

# Expõe e dispara a aplicação Sinatra
EXPOSE 4567

CMD ["ruby", "app.rb"]
