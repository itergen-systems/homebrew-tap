class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.4/rightstamp-0.2.4-macos-arm64.tar.gz"
      sha256 "7c591d053a3b620cec6d4c2deaaff6804859a40daa0028399b03b686969837f6"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.4/rightstamp-0.2.4-macos-x86_64.tar.gz"
      sha256 "3ea557ea7ae757c1dc6ebcb6446a4c3eeb214bb46b97e785e355d5a8ca106f1a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.4/rightstamp-0.2.4-linux-aarch64.tar.gz"
      sha256 "092eac5a546e4a05f6ecd6917bcfa8e4ae2a78c1e52a4551c9256e617ea3068a"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.4/rightstamp-0.2.4-linux-x86_64.tar.gz"
      sha256 "a58bec31d37fa2e2c1eb40b5482e9d659e120ba02a29bd17f82d6ac250e42992"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
