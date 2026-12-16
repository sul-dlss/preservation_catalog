# frozen_string_literal: true

# How long in-flight jobs get to finish on shutdown; puppet may set this through profile::solid_queue::hotswap_timeout.
SolidQueue.shutdown_timeout = ENV.fetch('SOLID_QUEUE_SHUTDOWN_TIMEOUT', 172_800).to_i.seconds
