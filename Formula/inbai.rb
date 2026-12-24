# typed: false
# frozen_string_literal: true

class Inbai < Formula
  desc "Agent-native email control plane CLI and server"
  homepage "https://github.com/keystonelabs-hub/inbai"
  version "0.1.0-beta.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.6/inbai_0.1.0-beta.6_darwin_arm64.tar.gz"
      sha256 "403871e99b0f9b8aeeea650f1080bf0d3a7d6aa26bf94956c28fd303741f4f11"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.6/inbai_0.1.0-beta.6_darwin_amd64.tar.gz"
      sha256 "11a79fa11f5ae545c2da80945edda38bc150fdbb4635dd214416ee76ebc34b06"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.6/inbai_0.1.0-beta.6_linux_arm64.tar.gz"
      sha256 "1a0f752553baf29cadc46033a68ba0bb3de454602ab93702380defd3aa51e9eb"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.6/inbai_0.1.0-beta.6_linux_amd64.tar.gz"
      sha256 "a66f9d90c079e6a259c68ed03e2a6393251665f0a7c4996be8dceb59dfd3cb09"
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
