FROM ruby:4.1@sha256:1708bf09b91141da03e853d11e20610753a2f9619c7fe2664b7b15c9b69ac3e2

COPY Gemfile Gemfile

RUN gem install bundler && bundle install

COPY lib lib
COPY resources resources

CMD bundle exec ruby lib/playground.rb