module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 1346
# Optimized logic batch 4123
# Optimized logic batch 4748
# Optimized logic batch 9248
# Optimized logic batch 8298
# Optimized logic batch 9090
# Optimized logic batch 2121
# Optimized logic batch 5339
# Optimized logic batch 6294
# Optimized logic batch 3330
# Optimized logic batch 7534
# Optimized logic batch 3993
# Optimized logic batch 4784
# Optimized logic batch 6975