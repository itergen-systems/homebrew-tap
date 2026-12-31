class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.9"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.9/rightstamp-0.2.9-macos-arm64.tar.gz"
      sha256 "3503841d338aaac2e8c477b7a4f6e7b8ccb99c5dd386586aed821989e9e7aa7f"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.9/rightstamp-0.2.9-macos-x86_64.tar.gz"
      sha256 "59bb0a00aabb936e025c2fe427990a58de14f1c7df3d2d2de919772243cf5f57"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.9/rightstamp-0.2.9-linux-aarch64.tar.gz"
      sha256 "897a1ea33a287065db65497fe3e21eb30a955c1afbdb0e9a9ac394797b15ddf6"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.9/rightstamp-0.2.9-linux-x86_64.tar.gz"
      sha256 "668b42db9f0b2619267adfb6620441a733781779a11a4178e818d83e8d90406e"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
