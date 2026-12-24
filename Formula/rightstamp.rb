class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.3/rightstamp-0.1.3-macos-arm64.tar.gz"
      sha256 "e28d29c16b4c2339912565f64156da018c6883c0bebfe416be617deca704b291"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.3/rightstamp-0.1.3-macos-x86_64.tar.gz"
      sha256 "4181db6b5e3b1faead17bbad25925aad28218c57c005774e577fe33af21c5ac5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.3/rightstamp-0.1.3-linux-aarch64.tar.gz"
      sha256 "96be726c2f658bffb716752d059851a8ea02c6daadd11fe633185d268785d157"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.3/rightstamp-0.1.3-linux-x86_64.tar.gz"
      sha256 "a90f99d1f5c945e0812093e44c3071d984bc635280c303f9a88f6bc57bb535ae"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
