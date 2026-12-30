class OpenkakaoCli < Formula
  desc "Unofficial KakaoTalk CLI for macOS"
  homepage "https://github.com/JungHoonGhae/openkakao-cli"
  version "2.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v2.0.0/openkakao-cli-aarch64-apple-darwin.tar.gz"
      sha256 "29f0be97385efeb41a5711fa2cd8c2def0f34ee9b926c6d53e8a2d0ea2fd92ae"
    else
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v2.0.0/openkakao-cli-x86_64-apple-darwin.tar.gz"
      sha256 "fd723e362ac0a2b60ab77e21b2ac7d6bb01d5d2aa057dea945efbd2fbb1c02eb"
    end
  end

  def install
    bin.install "openkakao-cli"
  end

  test do
    assert_match "openkakao-cli", shell_output("#{bin}/openkakao-cli --help")
  end
end
