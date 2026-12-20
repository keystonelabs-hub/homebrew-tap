# typed: false
# frozen_string_literal: true

class Inbai < Formula
  desc "Agent-native email control plane CLI and server"
  homepage "https://github.com/keystonelabs-hub/inbai"
  version "0.1.0-beta.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.1/inbai_0.1.0-beta.1_darwin_arm64.tar.gz"
      sha256 "b9cd73c2878de77e1046caf46497f0b25fb69a42f1a769f3131102e7e04ce281"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.1/inbai_0.1.0-beta.1_darwin_amd64.tar.gz"
      sha256 "993476f63020add0d2d81639ac117f01ade7c42625fef62ab7d6ad1e3126eca8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.1/inbai_0.1.0-beta.1_linux_arm64.tar.gz"
      sha256 "2bba3d752956baa8c575b03a9558de53981c3753125412a9df6849bb021bec13"
    else
      url "https://github.com/keystonelabs-hub/inbai/releases/download/v0.1.0-beta.1/inbai_0.1.0-beta.1_linux_amd64.tar.gz"
      sha256 "015c9f1c975dfd8d0f7775eaeaed3156e261e339ad388e98444d43da0b9a2326"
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
