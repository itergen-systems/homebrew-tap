class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.2.11"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.11/rightstamp-0.2.11-macos-arm64.tar.gz"
      sha256 "513c4f56b87b4570a5ee9e89afd0a36e74057499047eb00276d2fcbb0cc09d24"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.11/rightstamp-0.2.11-macos-x86_64.tar.gz"
      sha256 "1ed37fdd3cd33cfbe60c374103c5167143ebfe816e8dc9a69cfceef2e7fa430c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.11/rightstamp-0.2.11-linux-aarch64.tar.gz"
      sha256 "dbdea59e4461e47eecafbdbc65c5390e4c89e813b2cf35301466d176b0ba2a85"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.2.11/rightstamp-0.2.11-linux-x86_64.tar.gz"
      sha256 "c5adf5896843dd3d67003541dcfeea017a412c6981ca8ca8a2afc11983f38650"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
