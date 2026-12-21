class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.1/rightstamp-0.1.1-macos-arm64.tar.gz"
      sha256 "0a43bd50f9cda0423d18ffda7774776ee25667eaa24669f84bfcab79f21c7518"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.1/rightstamp-0.1.1-macos-x86_64.tar.gz"
      sha256 "13b93ae879afd42093bfc60fdb83894a75d11b89937666a450b6c27471aa8dc7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.1/rightstamp-0.1.1-linux-aarch64.tar.gz"
      sha256 "9333666337ce4c7a3df08afa63379753f0502df30543ae4270cd62e66b575357"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.1/rightstamp-0.1.1-linux-x86_64.tar.gz"
      sha256 "3a833949cb8908c272ae7ad9f422bc5260cd243053ae916b9864135beac1275d"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
