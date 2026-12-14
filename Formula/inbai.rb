# typed: false
# frozen_string_literal: true

class Inbai < Formula
  desc "Agent-native email control plane CLI and server"
  homepage "https://github.com/Impakta-io/inbai"
  version "0.1.0-alpha.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.6/inbai_0.1.0-alpha.6_darwin_arm64.tar.gz"
      sha256 "e91d764bb72ee001a003eabe9e57c2011585132517a84b3cd85ef2519bdae0ae"
    else
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.6/inbai_0.1.0-alpha.6_darwin_amd64.tar.gz"
      sha256 "ae7e3cf630a0dc814762705ac7f26a5b660bbc2ebe8e6d53f9e5236b42447cf4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.6/inbai_0.1.0-alpha.6_linux_arm64.tar.gz"
      sha256 "d418667faf54a0bcd60e5e33544122123cec7bf744c046dfdcee6d5aa5cdf51b"
    else
      url "https://github.com/Impakta-io/inbai/releases/download/v0.1.0-alpha.6/inbai_0.1.0-alpha.6_linux_amd64.tar.gz"
      sha256 "c79f9636ddc1cadd5628bfa8e7436fa16c54473b230d9dcfa04e1c46ee168c71"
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
