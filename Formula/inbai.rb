# typed: false
# frozen_string_literal: true

class Inbai < Formula
  desc "Agent-native email control plane CLI and server"
  homepage "https://github.com/keystonelabs-hub/inbai"
  version "0.1.0-beta.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.3/inbai_0.1.0-beta.3_darwin_arm64.tar.gz"
      sha256 "a97b32080b9b7ed36f01575ddebc1796a7561244fb0c3b83cd2e218a092561fc"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.3/inbai_0.1.0-beta.3_darwin_amd64.tar.gz"
      sha256 "bdbe52685eebf5187f8d5c8bc57b4a88672c02d10b3dd656967f1e922ec972f1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.3/inbai_0.1.0-beta.3_linux_arm64.tar.gz"
      sha256 "07986676498d6ac9f3489e1c3e6330e27e9a3d11c884dec51d6bdc3066c26e0e"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.3/inbai_0.1.0-beta.3_linux_amd64.tar.gz"
      sha256 "d1d3595a8a4acd325a7a9237cf141a555fca760cab44027701d206d9a2785a86"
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
