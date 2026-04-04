# Receitai

## About
"Receitai" is a project created by Renan Oliveira. Its main purpose is to serve as a tool that uses a Telegram bot to save recipes as well as allow users to search for them.

## Stack Technology
- **Ruby**: Core programming language
- **Sinatra (1.4.7)**: API Server framework
- **SQLite**: Relational database for storing recipes
- **Docker & Docker Compose**: Containerization and service orchestration
- **telegram-bot-ruby**: Library for integrating the Telegram bot with the server
- **RSpec**: Framework for writing and executing unit tests

## How to test locally

### Prerequisites
- Make sure you have Docker and Docker Compose installed on your machine.
- Obtain a Bot Token from Telegram (via BotFather).

### Running the Application
1. Set the required environment variable `BOT_TOKEN`. You can do this by exporting it in your terminal or creating a `.env` file if configured:
   ```bash
   export BOT_TOKEN="your_telegram_bot_token"
   ```
2. Build and start the containers using Docker Compose:
   ```bash
   docker-compose up --build
   ```
   *This will start the API server and the bot services, executing the necessary setup.*

### Running Tests
This project follows a Test-Driven Development (TDD) approach. To run the RSpec test suite locally inside the Docker container, run the following command in a new terminal window:
```bash
docker-compose run --rm api bundle exec rspec
```
*(Note: If your services are named differently in `docker-compose.yml`, replace `api` with the correct service name).*
