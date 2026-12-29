class OpenkakaoCli < Formula
  desc "Unofficial KakaoTalk CLI for macOS"
  homepage "https://github.com/JungHoonGhae/openkakao-cli"
  version "1.19.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v1.19.7/openkakao-cli-aarch64-apple-darwin.tar.gz"
      sha256 "e14d803b384d7d66d3f949f6d9be438c1f670030e6780b10f3de3c5ed11f02d2"
    else
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v1.19.7/openkakao-cli-x86_64-apple-darwin.tar.gz"
      sha256 "aa20d48d3354c3a916939d85f7568c00e65195580573d9e7868055ec487f0621"
    end
  end

  def install
    bin.install "openkakao-cli"
  end

  test do
    assert_match "openkakao-cli", shell_output("#{bin}/openkakao-cli --help")
  end
end
