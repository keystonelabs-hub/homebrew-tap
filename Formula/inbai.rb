# typed: false
# frozen_string_literal: true

class Inbai < Formula
  desc "Agent-native email control plane CLI and server"
  homepage "https://github.com/keystonelabs-hub/inbai"
  version "0.1.0-beta.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.7/inbai_0.1.0-beta.7_darwin_arm64.tar.gz"
      sha256 "24673d5d615f9fe9e4ad0c83e60e9cbf64746beb092536ce0292b35434363615"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.7/inbai_0.1.0-beta.7_darwin_amd64.tar.gz"
      sha256 "55306252aa1f2ade430138ac580b6435c58ade4c90699cab9351953093cc6787"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.7/inbai_0.1.0-beta.7_linux_arm64.tar.gz"
      sha256 "dbb66d8ca9b47950ecf60927fbe548c44e423a2c4228536e0ec2b16fe59a9eb9"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.7/inbai_0.1.0-beta.7_linux_amd64.tar.gz"
      sha256 "1d498c8a2620e4fe11c9a00a5a0d86944a4756fbfb0a7f48c47148656ce38c9b"
    end
  end

  def install
    bin.install "inbai"
    bin.install "inbaid"
  end

  test do
    assert_match "inbai #{version}", shell_output("#{bin}/inbai version")
    assert_match "inbaid #{version}", shell_output("#{bin}/inbaid version")
  end
end
