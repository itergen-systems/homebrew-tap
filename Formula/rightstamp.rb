class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.5/rightstamp-0.1.5-macos-arm64.tar.gz"
      sha256 "4de011e99c385d4d45b093da26ae069f0f002f4fac1573e742d084786cbaae2f"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.5/rightstamp-0.1.5-macos-x86_64.tar.gz"
      sha256 "3e5fd29d5acbd03206db217a3fb41fe8b525909ae5de7267450b48e2e0a552b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.5/rightstamp-0.1.5-linux-aarch64.tar.gz"
      sha256 "26d31ee90bf7d788d4a97ba9e8411ccae227e15ba2d9baa682aa6a929d79b03a"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.5/rightstamp-0.1.5-linux-x86_64.tar.gz"
      sha256 "454badb63925bc479ce64e7cd8bff04167cfa473e4dbd5f99c4c0f55b81d5c01"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
