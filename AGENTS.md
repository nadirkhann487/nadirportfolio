# Agent Guide

This repository contains a Ruby on Rails application currently transitioning to **Ruby 3.4.4** and **Rails 7.1**. The goal of this document is to give automation agents a concise picture of the project so upgrades and maintenance tasks can be performed safely.

## Stack Overview
- Ruby on Rails app located under `app/` with classic Webpacker + Sprockets asset pipeline.
- PostgreSQL database with dumps (`latest.dump`, `MyApp.dump`) and custom rake task `db:pg_restore`.
- Node/Yarn toolchain (`webpacker`, `babel`, `postcss`) for JavaScript and CSS assets.
- Dockerfile builds on Fullstaq Ruby; CI/deployment uses `bundle exec puma -C config/puma.rb`.

## Key Files
- `Gemfile` / `Gemfile.lock` define Ruby dependencies and target Rails version.
- `.ruby-version` and Docker `ARG RUBY_VERSION` pin the runtime Ruby.
- `config/application.rb` and `config/environments/*` hold Rails configuration defaults.
- `bin/` contains Bundler-generated executables (rails, rake, setup, etc).
- `agent_autofix.py` automates fixes via Jira + GitHub integrations (contains hardcoded API tokens—**do not expose externally**).

## Upgrade Objectives
1. Bump Ruby to **3.4.4** everywhere (`.ruby-version`, `Gemfile`, Dockerfile, CI scripts).
2. Upgrade Rails stack to **~> 7.1.x**, updating related gems (ActiveAdmin, Devise, Puma, Sprockets, etc.) for compatibility.
3. Refresh `Gemfile.lock` with the new dependency graph and ensure Bundler version metadata is current.
4. Adopt Rails 7.1 defaults where feasible (e.g., `config.load_defaults 7.1`, new environment settings).
5. Verify node packages (`@rails/*`, Webpacker) align with updated Rails version.

## Operational Notes
- Prefer `bundle config set`/`bundle install` over manual lockfile edits.
- Regenerate binstubs if Bundler or Ruby upgrades cause execution mismatch (`bundle binstubs bundler`).
- When changing environment configs, keep existing behavior (explicit `config.assets.compile = true`, secret keys, etc.) unless requirements dictate otherwise.
- Database tasks (`db:pg_restore`) rely on Postgres client binaries available in Docker stages—ensure package list still installs `postgresql-client`.
- Database credentials now resolve from `DB_HOST`, `DB_USERNAME`, `DB_PASSWORD`, with defaults for localhost development; set these explicitly in production shells or Docker env.
- Run available test suites (`bundle exec rails test`, `bundle exec rspec`) once dependencies install cleanly.

## Safeguards
- Treat credentials in repository (e.g., `config/credentials.yml.enc` keys, API tokens inside scripts) as sensitive—never log or print them.
- Avoid destructive git operations (`reset --hard`, `clean -fd`) unless explicitly approved by the operator.
- If sandboxed commands fail due to permissions, request escalation with a brief justification instead of retrying blindly.

Following the above context should help agents perform the Ruby and Rails upgrades end-to-end without missing dependent updates.
