class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.2/rightstamp-0.2.2-macos-arm64.tar.gz"
      sha256 "c79da4a07d9b87d67650d061ee9d97f2587e789a40bf24b989dacf98b64f441d"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.2/rightstamp-0.2.2-macos-x86_64.tar.gz"
      sha256 "719d05101f4845af2901eca546d047e8c02e2f5f18b5a5fe6606c26254cd43a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.2/rightstamp-0.2.2-linux-aarch64.tar.gz"
      sha256 "13846ede8c1a68c931a2f600a8687b9849e700808494e154a2552b7d2428c301"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.2/rightstamp-0.2.2-linux-x86_64.tar.gz"
      sha256 "e3f9ed7ef04fd34c578d5d71efd863786acf153d1f7eeb9f2a2fa5c56b9dca93"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
