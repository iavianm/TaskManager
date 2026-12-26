# TaskManager

[![CI](https://github.com/iavianm/TaskManager/actions/workflows/main.yml/badge.svg?branch=develop)](https://github.com/iavianm/TaskManager/actions/workflows/main.yml) [![Coverage Status](https://coveralls.io/repos/github/iavianm/TaskManager/badge.svg?branch=develop)](https://coveralls.io/github/iavianm/TaskManager?branch=develop)

A kanban board for a development team, built with Ruby on Rails and React.

Tasks move across the board from *new* to *released*. Each task has an author, an assignee, a due date and an optional picture, and the author gets an email when the task is created, changed or deleted.

## Features

- **Board.** Drag cards between columns; columns load more tasks on demand.
- **Workflow.** A state machine on the server allows only valid moves, for example a task reaches code review only after QA.
- **Pictures.** Attach an image to a task and crop it before upload.
- **Emails in the background.** Notifications are sent by Sidekiq with throttling.
- **Accounts.** Sign in, developer sign up, and password reset by an email link that expires in 24 hours.
- **Admin area.** User management and the Sidekiq dashboard, available to admins only.

## Stack

| Part | Tools |
| --- | --- |
| Backend | Ruby 2.7, Rails 6.1, PostgreSQL, Redis, Sidekiq |
| Frontend | React 18, Redux Toolkit, Material UI, Webpacker |
| API | JSON, Active Model Serializers, Ransack, Kaminari |
| Tests | Minitest, Factory Bot, SimpleCov |

## Running locally

You need Docker.

```bash
git clone https://github.com/iavianm/TaskManager.git
cd TaskManager
docker compose build
docker compose run --rm web sh -c "gem install bundler:2.2.33 && bundle install && yarn install && bin/rails db:prepare"
docker compose up
```

Open http://localhost:3000. The demo users are listed in [`db/seeds.rb`](db/seeds.rb).

In development, emails are not sent: read them at http://localhost:3000/letter_opener.

## Tests

```bash
docker compose run --rm -e RAILS_ENV=test web sh -c "bin/rails db:prepare && bin/rails test"
```

## API

All endpoints are under `/api/v1`, return JSON and require a signed-in user. Without one they answer `401`.

| Method | Path | Action |
| --- | --- | --- |
| GET | `/tasks` | List tasks, with filters, sorting and pages |
| GET | `/tasks/:id` | Show a task |
| POST | `/tasks` | Create a task |
| PUT | `/tasks/:id` | Update a task or move it to another state |
| DELETE | `/tasks/:id` | Delete a task |
| PUT | `/tasks/:id/attach_image` | Attach a picture |
| PUT | `/tasks/:id/remove_image` | Remove the picture |
| GET | `/users` | List users |
| GET | `/users/:id` | Show a user |
