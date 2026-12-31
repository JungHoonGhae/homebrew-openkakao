class OpenkakaoCli < Formula
  desc "Unofficial KakaoTalk CLI for macOS"
  homepage "https://github.com/JungHoonGhae/openkakao-cli"
  version "2.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v2.1.0/openkakao-cli-aarch64-apple-darwin.tar.gz"
      sha256 "5b1e213af72605c4d7d67f068cd2d10e82f9eb055c37ef5ed76b1e6d60d7353b"
    else
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v2.1.0/openkakao-cli-x86_64-apple-darwin.tar.gz"
      sha256 "7c85e0f348e24df4f6e51b6238cfaac4392d71735440f7859013f9abaa7ffed1"
    end
  end

  def install
    bin.install "openkakao-cli"
  end

  test do
    assert_match "openkakao-cli", shell_output("#{bin}/openkakao-cli --help")
  end
end
