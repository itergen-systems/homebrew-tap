class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.3/rightstamp-0.2.3-macos-arm64.tar.gz"
      sha256 "63435a446c5e7271a750e477bf962b6b7d8ad9481bfefde9cce04a944ab01d4c"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.3/rightstamp-0.2.3-macos-x86_64.tar.gz"
      sha256 "241ae5eea972f82f0a0b6e9a1df34e037700a6927cecd69513e3b703cc1b6142"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.3/rightstamp-0.2.3-linux-aarch64.tar.gz"
      sha256 "ac49ef9efb98e1ffc6a03fb2083ce6445217372f91e9dc7d0eabe738d9d77a7e"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.3/rightstamp-0.2.3-linux-x86_64.tar.gz"
      sha256 "084a7bc6a642c3de4e7e1407b6cde42859d51cd3caf71871f78e2afdf61e787f"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
