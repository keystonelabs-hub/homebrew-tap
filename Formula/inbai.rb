# typed: false
# frozen_string_literal: true

class Inbai < Formula
  desc "Agent-native email control plane CLI and server"
  homepage "https://github.com/Impakta-io/inbai"
  version "0.1.0-alpha.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.7/inbai_0.1.0-alpha.7_darwin_arm64.tar.gz"
      sha256 "23b46c435ba4373dac016c3146bb29ca6574b279282d42bb5ab3a34241885ab8"
    else
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.7/inbai_0.1.0-alpha.7_darwin_amd64.tar.gz"
      sha256 "d54195d16281c4d5bd1de7b460b91b5b2867842e69684c77907a51e9c70fb057"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.7/inbai_0.1.0-alpha.7_linux_arm64.tar.gz"
      sha256 "f0d98aae415c808439dbc1815200f52d5ba4e4b0f705e8f82d628a025953a0cf"
    else
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.7/inbai_0.1.0-alpha.7_linux_amd64.tar.gz"
      sha256 "59a08a948a1ff1e5af46735e1034253914d6449682119f70cc1458bcf0ddb0ee"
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
