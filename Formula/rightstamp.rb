class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.5/rightstamp-0.2.5-macos-arm64.tar.gz"
      sha256 "8e10e17a9aea1e6f260622a5686b71e08b2859f6b757b40096af4ae5be0bcaba"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.5/rightstamp-0.2.5-macos-x86_64.tar.gz"
      sha256 "0e348f9955a7e0ada7168d5b9808f689d6baf326d90d3d5cccfccfa544779430"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.5/rightstamp-0.2.5-linux-aarch64.tar.gz"
      sha256 "65b7e5c8e629daa8d86ad87556ea2b58afc86c4e30eb2c2b5c64a249927a80de"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.5/rightstamp-0.2.5-linux-x86_64.tar.gz"
      sha256 "66ac43856c00173ecc9c7c77229aa81f69f6f78ed15a89ccb85bbae846f23e0f"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
