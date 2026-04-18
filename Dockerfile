# syntax=docker/dockerfile:1
# Traffic Management System - Rails 8 application

FROM ruby:3.4-alpine AS base

# Install packages needed for build and runtime
RUN apk add --no-cache \
    build-base \
    curl \
    sqlite-dev \
    sqlite-libs \
    tzdata

# Set production environment
ENV RAILS_ENV=production
ENV RAILS_SERVE_STATIC_FILES=true

# Create app directory
WORKDIR /rails

# Install gems
COPY Gemfile Gemfile.lock ./
RUN bundle config set --local deployment 'true' && \
    bundle config set --local without 'development test' && \
    bundle install -j$(nproc)

# Copy application code
COPY . .

# Precompile bootsnap (optional, for faster boot)
RUN bundle exec bootsnap precompile --gemfile app/ lib/

# Expose port
EXPOSE 3000

# Use non-root user
RUN adduser -D rails
USER rails

# Start Puma
CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]
