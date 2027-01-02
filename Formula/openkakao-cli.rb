class OpenkakaoCli < Formula
  desc "Unofficial KakaoTalk CLI for macOS"
  homepage "https://github.com/JungHoonGhae/openkakao-cli"
  version "2.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v2.2.0/openkakao-cli-aarch64-apple-darwin.tar.gz"
      sha256 "b9f628e9607ff2087a206813d50dc1cfdfb1af9e9c899d5f138e2545a7a30876"
    else
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v2.2.0/openkakao-cli-x86_64-apple-darwin.tar.gz"
      sha256 "b82dc50dd396fac236f962cac1c0227e78188e275742eac56d038d021d48dd77"
    end
  end

  def install
    bin.install "openkakao-cli"
  end

  test do
    assert_match "openkakao-cli", shell_output("#{bin}/openkakao-cli --help")
  end
end
