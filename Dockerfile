FROM ruby:3.2

WORKDIR /app

# Install dependencies
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy app files
COPY . .

# Expose the port Sinatra will run on
EXPOSE 8080

# Set environment to production
ENV RACK_ENV=production
ENV APP_PORT=8080

# Entrypoint for Fly.io (host provides env vars)
CMD ["bundle", "exec", "ruby", "server.rb"]