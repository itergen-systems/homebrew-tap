class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.1.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.6/rightstamp-0.1.6-macos-arm64.tar.gz"
      sha256 "f861435bcf3c8a14cabd8d211d32f9a1af4a79260116ac77ac8a56b2106a7e6b"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.6/rightstamp-0.1.6-macos-x86_64.tar.gz"
      sha256 "cdeeee4f6cf2486add914c9f6de192798848b5c7a7ab0e6e29c7d4d4b0a1f0f8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.6/rightstamp-0.1.6-linux-aarch64.tar.gz"
      sha256 "18498329755f99ca0ab5eb9a020bf81ac20259b2d93966aa28e83b6bdf147acd"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.6/rightstamp-0.1.6-linux-x86_64.tar.gz"
      sha256 "94624da15840205503bc08649312e9afbed61410d85680a8bf90f85c5d1a714c"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
