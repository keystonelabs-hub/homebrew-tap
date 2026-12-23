# typed: false
# frozen_string_literal: true

class Inbai < Formula
  desc "Agent-native email control plane CLI and server"
  homepage "https://github.com/keystonelabs-hub/inbai"
  version "0.1.0-beta.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.4/inbai_0.1.0-beta.4_darwin_arm64.tar.gz"
      sha256 "9a4aa6e8b2ece85edeb51421c16a61b22fe391c1f33cd4373f1db023d0d449cd"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.4/inbai_0.1.0-beta.4_darwin_amd64.tar.gz"
      sha256 "e7ab4df21ed2604a96ec986670093594f76de6f186f03d90ca4a66389cbc6c37"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.4/inbai_0.1.0-beta.4_linux_arm64.tar.gz"
      sha256 "7e10079389701d27ee6c241e565e5e4484aa397f0493eb45be48f96ed8702ac8"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.4/inbai_0.1.0-beta.4_linux_amd64.tar.gz"
      sha256 "7def676af976fbc4ae7d8489e1ba1d931222c93d67374128be7edb7b5e74c7ff"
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
