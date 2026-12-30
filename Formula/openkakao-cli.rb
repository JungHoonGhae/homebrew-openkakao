class OpenkakaoCli < Formula
  desc "Unofficial KakaoTalk CLI for macOS"
  homepage "https://github.com/JungHoonGhae/openkakao-cli"
  version "1.20.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v1.20.0/openkakao-cli-aarch64-apple-darwin.tar.gz"
      sha256 "7a3d386168d28247ba4090cc391933495d0643023c9eade52b187c99a5ff7a9a"
    else
      url "https://github.com/JungHoonGhae/openkakao-cli/releases/download/v1.20.0/openkakao-cli-x86_64-apple-darwin.tar.gz"
      sha256 "0a3f0a22fb0cf835b0d47ed9855ce61f17ee4965aa85b3a844f389f7d131efe5"
    end
  end

  def install
    bin.install "openkakao-cli"
  end

  test do
    assert_match "openkakao-cli", shell_output("#{bin}/openkakao-cli --help")
  end
end
