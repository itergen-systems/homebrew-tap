class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.4/rightstamp-0.1.4-macos-arm64.tar.gz"
      sha256 "153dd579ce74f5c32925cc72a12caeb743e8780b04ba7a9eac681a39a3e78391"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.4/rightstamp-0.1.4-macos-x86_64.tar.gz"
      sha256 "415b7821f1cf79c03e1b5d2742728771b278024119876356ab1b80a78cc3837a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.4/rightstamp-0.1.4-linux-aarch64.tar.gz"
      sha256 "8d4f7409f8e87413af1947f44836da403d41cd5cdd3a3d410b96e00b47cb859c"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.4/rightstamp-0.1.4-linux-x86_64.tar.gz"
      sha256 "1118c61de3207d2aeff39f9d98efc6d5dd152dd521573a163f68dcdcb833092a"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
