FROM ruby:3.4@sha256:f27392919e908fcde59839b4d2f126e520a27a27318266d58c332d4e6c59bdef

COPY Gemfile Gemfile

RUN gem install bundler && bundle install

COPY lib lib
COPY resources resources

CMD bundle exec ruby lib/playground.rb