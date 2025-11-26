FROM ruby:2.6.1
RUN apt-get update && apt-get install -y build-essential nodejs
RUN mkdir -p /app
WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN gem install bundler -v '1.17.3' && bundle install --jobs 20 --retry 5
COPY . ./
EXPOSE 3000
CMD ["rails", "s"]