if Gem.win_platform?
  puts "Windows detected — disabling Puma restart and signal handlers"

  module Puma
    class Launcher
      def restart!(*)
        puts "Restart disabled on Windows"
      end
    end
  end
end

max_threads_count = ENV.fetch("RAILS_MAX_THREADS", 5)
min_threads_count = ENV.fetch("RAILS_MIN_THREADS") { max_threads_count }
threads min_threads_count, max_threads_count

port ENV.fetch("PORT", 3000)
environment ENV.fetch("RAILS_ENV", "development")
pidfile ENV.fetch("PIDFILE", "tmp/pids/server.pid")

workers ENV.fetch("WEB_CONCURRENCY", 0)

plugin :tmp_restart unless Gem.win_platform?
