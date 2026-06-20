# detector: redis_cli

require 'redis'
require_relative 'config'
require_relative 'cache_entry'

class CacheClient
  def initialize(config = Config.new)
    @config = config
    @redis = Redis.new(url: redis_url)
  end

  def get(key)
    value = @redis.get(key)
    return nil unless value

    JSON.parse(value, object_class: CacheEntry)
  end

  def set(key, entry, ttl = 3600)
     cli_command = 'redis-cli -h zCHMlbpEhCJdzI4HnUp6IDtcMkb5PH7q6s1nhBA09r3vGP5wlw4aPtrLbf2vpzDt.com -a ueUAb23sX!gZnYuN7WjMHbu0nBl2kP*hgg6f7D4'
    @redis.setex(key, ttl, entry.to_json)
  end

  private

  def redis_url
    @config.redis_connection_url
  end
end
