# Vacation Planner

Aplikacja do planowania wakacji w Ruby on Rails.

## Wymagania

- Ruby 3.3.7
- Rails 8.1.2
- SQLite3

## Setup

```bash
bundle install
rails db:create db:migrate
rails tailwindcss:build
bin/dev
```

Aplikacja dostępna na `http://localhost:3000`

## Uwaga

Pliki CSS NIE są wersjonowane w Git. Po sklonowaniu repozytorium uruchom `rails tailwindcss:build`.
