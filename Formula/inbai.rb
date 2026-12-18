# typed: false
# frozen_string_literal: true

class Inbai < Formula
  desc "Agent-native email control plane CLI and server"
  homepage "https://github.com/Impakta-io/inbai"
  version "0.1.0-alpha.8"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.8/inbai_0.1.0-alpha.8_darwin_arm64.tar.gz"
      sha256 "4b9457d4cd094e8097275ef929672108b2fae6e7d1fb0f8f173acaa8144c2aa7"
    else
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.8/inbai_0.1.0-alpha.8_darwin_amd64.tar.gz"
      sha256 "726278c6d99a3eaaffd8334bf68ebe9584f44882700d8667a954c56c39a3c4e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.8/inbai_0.1.0-alpha.8_linux_arm64.tar.gz"
      sha256 "aec9e26eb8ab655f10fe901b8585b2936336ea91b8ee3e0e5000cdb78a970426"
    else
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.8/inbai_0.1.0-alpha.8_linux_amd64.tar.gz"
      sha256 "ad799cf9a06166b76d4e5f3405bc4e4eb2fb2abe1bf8a22129c941b9675574ed"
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
