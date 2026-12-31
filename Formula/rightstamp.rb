class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.6/rightstamp-0.2.6-macos-arm64.tar.gz"
      sha256 "01a0152c539d7e6e9e1e1c82e8185b045787f4f8f73ccd78cfd19e521f2c7667"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.6/rightstamp-0.2.6-macos-x86_64.tar.gz"
      sha256 "6411319fc492ca45e39d293e103832be0ac194b64f05c820b77ace79274ab25c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.6/rightstamp-0.2.6-linux-aarch64.tar.gz"
      sha256 "5abadabc8fab8721049ab1e44923dbabb8a210c6594fece26d39f691f1a8276c"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.6/rightstamp-0.2.6-linux-x86_64.tar.gz"
      sha256 "1a697360a5d4f2af29327f762f7171c6e91b3b66fba099f6e22512473be9eca7"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
