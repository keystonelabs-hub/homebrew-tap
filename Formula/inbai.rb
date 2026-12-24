# typed: false
# frozen_string_literal: true

class Inbai < Formula
  desc "Agent-native email control plane CLI and server"
  homepage "https://github.com/keystonelabs-hub/inbai"
  version "0.1.0-beta.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.5/inbai_0.1.0-beta.5_darwin_arm64.tar.gz"
      sha256 "fc9a5ee03887be60f1dcbd98ed6152c36a9ae0a5a78f4733e9bad2d1700b88c1"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.5/inbai_0.1.0-beta.5_darwin_amd64.tar.gz"
      sha256 "4fa47cfd11d07adac148626593f84514a7a4eb4045900349a3baba121a4c07c4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.5/inbai_0.1.0-beta.5_linux_arm64.tar.gz"
      sha256 "b1885ce80bc9d3c486e627dd91e33b6dc2206185780227fbf866667f78b86292"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.5/inbai_0.1.0-beta.5_linux_amd64.tar.gz"
      sha256 "d6c13addd6a1cf0c7ab8419b14943274fa9fb310a846af98cf6ddd09aabf9ff0"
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
