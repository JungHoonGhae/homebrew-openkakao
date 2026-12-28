class OpenkakaoCli < Formula
  desc "Unofficial KakaoTalk CLI for macOS"
  homepage "https://github.com/JungHoonGhae/openkakao-cli"
  version "1.19.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v1.19.6/openkakao-cli-aarch64-apple-darwin.tar.gz"
      sha256 "ee5eac0f1997744b1b2e549506021717c9d0a57030ee7bf12e1fa03934e8baed"
    else
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v1.19.6/openkakao-cli-x86_64-apple-darwin.tar.gz"
      sha256 "7a370cec14fd4b89487292590d1a4d0ec422c81f611a12738364178906f07d75"
    end
  end

  def install
    bin.install "openkakao-cli"
  end

  test do
    assert_match "openkakao-cli", shell_output("#{bin}/openkakao-cli --help")
  end
end
