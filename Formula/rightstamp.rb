class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.1/rightstamp-0.2.1-macos-arm64.tar.gz"
      sha256 "97fd9713eb7d0a040ed6d1dc396dd790d03d306657172172f69f53bed56a54ee"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.1/rightstamp-0.2.1-macos-x86_64.tar.gz"
      sha256 "cdaf16bec12ec3fd354416903ba279aecab57f3bb8a0ac96e465826a6308940a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.1/rightstamp-0.2.1-linux-aarch64.tar.gz"
      sha256 "73849c81ce6b2416298d80f26dbe359ed4bd377ee7133f8714cc403401e900ef"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.1/rightstamp-0.2.1-linux-x86_64.tar.gz"
      sha256 "7a10eaccb38b5d38bd65188e4039ddbe39df09e8d9f9c1c8ed31aaeb7737750a"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
