require_relative "lib/active_canvas/version"

Gem::Specification.new do |spec|
  spec.name        = "active_canvas"
  spec.version     = ActiveCanvas::VERSION
  spec.authors     = ["Giovanni Panasiti"]
  spec.email       = ["giova.panasiti@gmail.com"]
  spec.homepage    = "https://github.com/giovapanasiti/active_canvas"
  spec.summary     = "A mountable Rails CMS engine for managing static pages"
  spec.description = "ActiveCanvas provides a simple CMS for creating and managing static pages with an admin interface (vendored & multi-tenant patched for PPR)"
  spec.license     = "MIT"

  spec.metadata = {
    "homepage_uri" => "https://github.com/giovapanasiti/active_canvas",
    "source_code_uri" => "https://github.com/giovapanasiti/active_canvas"
  }

  spec.files = Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  spec.require_paths = ["lib"]

  spec.add_dependency "rails", ">= 8.0.0"
  spec.add_dependency "ruby_llm", ">= 1.0"
end
