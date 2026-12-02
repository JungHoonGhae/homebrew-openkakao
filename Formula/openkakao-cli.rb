class OpenkakaoCli < Formula
  desc "Unofficial KakaoTalk CLI for macOS"
  homepage "https://github.com/JungHoonGhae/openkakao-cli"
  version "1.19.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v1.19.5/openkakao-cli-aarch64-apple-darwin.tar.gz"
      sha256 "75647ed46c176d802a1ac936021da0a0dd27ea9052dbda010623603389d063d1"
    else
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v1.19.5/openkakao-cli-x86_64-apple-darwin.tar.gz"
      sha256 "96c0426113d48ed6c3c19e2b803dcac5832fa9d48733d74d65d879584bd37baf"
    end
  end

  def install
    bin.install "openkakao-cli"
  end

  test do
    assert_match "openkakao-cli", shell_output("#{bin}/openkakao-cli --help")
  end
end
