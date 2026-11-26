require "liquid"
require "active_canvas/version"
require "active_canvas/configuration"
require "active_canvas/data_sources/errors"
require "active_canvas/data_sources/param_spec"
require "active_canvas/data_sources/source"
require "active_canvas/data_sources/registration"
require "active_canvas/data_sources"
require "active_canvas/engine"

# Load RubyLLM if available for AI features
begin
  require "ruby_llm"
rescue LoadError
  # RubyLLM is optional - AI features will be disabled if not available
end

module ActiveCanvas
  class << self
    def configuration
      @configuration ||= Configuration.new
    end

    def configure
      yield(configuration)
    end

    def config
      configuration
    end

    # ID des aktuellen Mandanten (Parking) oder nil im globalen Kontext.
    def current_tenant_id
      resolver = config.tenant_id_resolver
      resolver.respond_to?(:call) ? resolver.call : nil
    end
  end
end
