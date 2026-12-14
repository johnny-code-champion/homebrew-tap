class Doorman < Formula
  desc "Terminal occupancy check for Adam Bellevue's office"
  homepage "https://github.com/johnny-code-champion/doorman"
  version "1.1.1"

  on_macos do
    on_arm do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.1.1/doorman-v1.1.1-darwin-arm64.tar.gz"
      sha256 "763ffadc288b6c3f1bd042001f6fcde17a0e35498a03aabf287c22e70a902439"
    end
    on_intel do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.1.1/doorman-v1.1.1-darwin-amd64.tar.gz"
      sha256 "78b3e99fb3f0d5048ae1a4904327e5a35e0950480fd5052b6718c651c577db78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.1.1/doorman-v1.1.1-linux-arm64.tar.gz"
      sha256 "dd3b4c463f5f215074f1cc903ec95455aa17852f0e2c769e7f4bfb4d69ca0ced"
    end
    on_intel do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.1.1/doorman-v1.1.1-linux-amd64.tar.gz"
      sha256 "4111f852aef17fc2aa40147d6ba7f85447b1bd4596d9c94b8e9145f917444eb3"
    end
  end

  def install
    binary = Dir["doorman-*"].first
    bin.install binary => "doorman"
  end

  test do
    assert_match "doorman 1.1.1", shell_output("#{bin}/doorman --version")
  end
end
