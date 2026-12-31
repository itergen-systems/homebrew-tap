class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.7/rightstamp-0.2.7-macos-arm64.tar.gz"
      sha256 "7be4d7fca597ae3a72db372d9f471ece70ee03cf825426ac50b9318741aa89a1"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.7/rightstamp-0.2.7-macos-x86_64.tar.gz"
      sha256 "5361a03aed42e7149575229c1a1904293eaddcbf3b35f6bf2dbd0fd8d6ce6966"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.7/rightstamp-0.2.7-linux-aarch64.tar.gz"
      sha256 "97d980fb3cc7c63c007caff334bfb866266ba04a59eeaec319bfa55ce035a29f"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.7/rightstamp-0.2.7-linux-x86_64.tar.gz"
      sha256 "fddc8937e56663449b65a24bd5675a9e7d1050faa0ca214f48b757c6a6a185d0"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
