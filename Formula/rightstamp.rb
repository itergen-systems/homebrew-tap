class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.8"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.8/rightstamp-0.2.8-macos-arm64.tar.gz"
      sha256 "aec874ad0c73c726ee53c35f7642deb4ffe26b5121f6d80ba8f9a45e3d5355af"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.8/rightstamp-0.2.8-macos-x86_64.tar.gz"
      sha256 "de2db4e5879efd05e9c2c8119af6a6de5b55495db50e3aa1c64b8c52ad04d53f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.8/rightstamp-0.2.8-linux-aarch64.tar.gz"
      sha256 "61d562cc97698330ce6c40302b936014a55b94bf41a28d60a620acd51f918e27"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.8/rightstamp-0.2.8-linux-x86_64.tar.gz"
      sha256 "bcd7ae6d83a94df6ae6604e6f69ce2563567335dbe434e21f59cb6f57e06705b"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
