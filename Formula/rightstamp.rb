class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.0/rightstamp-0.2.0-macos-arm64.tar.gz"
      sha256 "d4617ffbd4b064e4b460df72a2cbbd97e017c22b4ada9bbb0205e89acdd9239f"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.0/rightstamp-0.2.0-macos-x86_64.tar.gz"
      sha256 "5eaef025de3b7340412c8c739e58360725145cc0cd7181838cd581983ef43340"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.0/rightstamp-0.2.0-linux-aarch64.tar.gz"
      sha256 "391c7a1be4b9b2af47118962cbae4f747863431c19a394adb7b62e338b5f4fcc"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.0/rightstamp-0.2.0-linux-x86_64.tar.gz"
      sha256 "d2dc6256dfc9a7b2873659bf1e10fe0bf04ec404938f2c9b7012a5391aa44cc1"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
