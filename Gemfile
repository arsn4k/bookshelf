source "https://rubygems.org"

gem "rails", "~> 7.1.3"
gem "sprockets-rails"
gem "puma", ">= 5.0"
gem "importmap-rails"
gem "turbo-rails", "~> 1.5"
gem "tzinfo-data", platforms: %i[windows jruby]

gem "devise"
gem "kaminari"
gem "rails-i18n", "~> 7.0"
gem "devise-i18n"

# Сумісність з новими версіями Ruby (3.4+), де ці бібліотеки вийшли зі стандартної
gem "base64"
gem "bigdecimal"
gem "mutex_m"
gem "drb"

group :development, :test do
  gem "sqlite3", "~> 1.4"
  gem "rspec-rails"
  gem "factory_bot_rails"
  gem "shoulda-matchers"
end

# PostgreSQL потрібна лише для розгортання (встановлюється з BUNDLE_WITH=production)
group :production, optional: true do
  gem "pg", "~> 1.1"
end
