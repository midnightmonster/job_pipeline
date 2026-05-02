# frozen_string_literal: true

require_relative "lib/job_pipeline/version"

Gem::Specification.new do |spec|
  spec.name = "job_pipeline"
  spec.version = JobPipeline::VERSION
  spec.authors = ["midnightmonster"]
  spec.homepage = "https://github.com/midnightmonster/job_pipeline"
  spec.summary = "Job pipeline for Ruby"
  spec.license = "MIT"

  spec.required_ruby_version = ">= 3.1"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"

  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0").reject do |f|
      (File.expand_path(f) == __FILE__) ||
        f.start_with?("bin/", "test/", "spec/", ".git", ".github", "Gemfile")
    end
  end

  spec.require_paths = ["lib"]
end
