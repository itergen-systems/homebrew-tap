class Rightstamp < Formula
  desc "Lightweight, IDE-agnostic CLI for managing git-backed copyright headers"
  homepage "https://github.com/itergen-systems/Rightstamp"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.2/rightstamp-0.1.2-macos-arm64.tar.gz"
      sha256 "c872967eaf3979cea982bcca5939a79b92b3ae48e750ae78c0aa23e86a2b5407"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.2/rightstamp-0.1.2-macos-x86_64.tar.gz"
      sha256 "1e0184c2127f9ee276ca13092119b700a3b8ddea9ee57523e92d2898eb76d5ed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.2/rightstamp-0.1.2-linux-aarch64.tar.gz"
      sha256 "6ed1f6f2cb0fe050edd78c30a016172b06245dd1f73952aac36b6ebe1fbae76e"
    else
      url "https://github.com/itergen-systems/Rightstamp/releases/download/v0.1.2/rightstamp-0.1.2-linux-x86_64.tar.gz"
      sha256 "578becc9abd077304c28c538a5de835f4f4129f43ce40c12295295968252162c"
    end
  end

  def install
    bin.install "rightstamp"
  end

  test do
    assert_match "rightstamp #{version}", shell_output("#{bin}/rightstamp --version")
  end
end
