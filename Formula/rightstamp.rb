class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.10"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.10/rightstamp-0.2.10-macos-arm64.tar.gz"
      sha256 "095c8b7a1e9a6b50bd42a17b44dd363501e878427313b2d89c3305412938ec50"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.10/rightstamp-0.2.10-macos-x86_64.tar.gz"
      sha256 "35d8a16c4563db8abc5a2271c3ea42959da88977c137d0f1c24183c0fa84b362"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.10/rightstamp-0.2.10-linux-aarch64.tar.gz"
      sha256 "442ac4774ef76d041c91576786d6790e81b9d0d04001c3f272e31f80b1ab744a"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.10/rightstamp-0.2.10-linux-x86_64.tar.gz"
      sha256 "2a038ee8820455e16c531f133fcebd7f22dd537746cf7cbc5fcf37707a7ffc04"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
