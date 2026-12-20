# typed: false
# frozen_string_literal: true

class Inbai < Formula
  desc "Agent-native email control plane CLI and server"
  homepage "https://github.com/keystonelabs-hub/inbai"
  version "0.1.0-beta.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.2/inbai_0.1.0-beta.2_darwin_arm64.tar.gz"
      sha256 "7070dad55fa5278d82904aa58fe82de31b5c2f1f5760db92f576f9f46be7d873"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.2/inbai_0.1.0-beta.2_darwin_amd64.tar.gz"
      sha256 "b8713855ce4c385e6281e68cff45597c2d50d813f1da7460dfe45023a25b3214"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.2/inbai_0.1.0-beta.2_linux_arm64.tar.gz"
      sha256 "a6dcaef2c2e72e8af652c7e1e1d701e6b2ccb5ca771940699d2103b34d55407f"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.2/inbai_0.1.0-beta.2_linux_amd64.tar.gz"
      sha256 "a0d4052a6f45f8b842711fc5c4843044dede14b638c81c669911cac2246e0543"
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
