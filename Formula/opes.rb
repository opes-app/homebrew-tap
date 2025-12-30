# typed: false
# frozen_string_literal: true

class Opes < Formula
  desc "AI-powered financial CLI for Opes platform"
  homepage "https://github.com/opes-app/opes"
  version "2.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/opes-app/opes/releases/download/cli-v2.0.2/opes-darwin-arm64"
      sha256 "e0fa7147759a3b0ece2fa5c0fde8dac77f3e304586e20ce206ac47b8c99ea2f0"
    end
  end

  def install
    binary_name = stable.url.split("/").last
    bin.install binary_name => "opes"
  end

  test do
    assert_match "Opes CLI", shell_output("#{bin}/opes --help")
  end
end
