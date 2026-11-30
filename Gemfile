# frozen_string_literal: true

# CE_REF pins the Community Engine gem (better_together) to one commit; the committed Gemfile.lock records it,
# the same way host apps pin it. The specs only load CE's lib (consent and cookie policy), so this Gemfile keeps
# just the test gems rather than mirroring CE's full host-app Gemfile.
# To work against a local CE checkout instead:  bundle config set local.better_together ../community-engine-rails
# Moving CE_REF: update it, run bundle lock, commit both Gemfile and Gemfile.lock.
CE_REF = '4a405c53a68f3bf2238a10d91c60c31718041326'

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

gemspec

gem 'better_together', github: 'better-together-org/community-engine-rails', ref: CE_REF

# Forks that CE's own Gemfile sources from GitHub; the gem resolves against them, not rubygems
gem 'pundit-resources', '~> 1.1.4', github: 'better-together-org/pundit-resources'
gem 'storext', github: 'better-together-org/storext'

group :development, :test do
  gem 'activesupport'
  gem 'i18n'
  gem 'minitest', '~> 5.20'
  gem 'rake', '~> 13.0'
  gem 'rspec', '~> 3.13'
  gem 'rubocop', '~> 1.60'
end
