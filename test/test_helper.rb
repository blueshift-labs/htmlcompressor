require 'minitest/autorun'
require 'htmlcompressor/compressor'
require_relative 'support/email_semantics'

module HtmlCompressor

  module TestFixtures
    EMAIL_PRESERVE_PATTERNS = EmailSemantics::BSFT_OPTIONS.fetch(:preserve_patterns)
  end

  class TestCompressor < Minitest::Test

    private

    def resource_path
      File.join File.expand_path(File.dirname(__FILE__)), 'resources', 'html'
    end

    def read_resource file
      File.open File.join(resource_path, file), 'r' do |f|
        return f.readlines.join('')
      end
    end

  end

end
