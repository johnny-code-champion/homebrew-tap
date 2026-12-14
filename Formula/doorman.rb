class Doorman < Formula
  desc "Terminal occupancy check for Adam Bellevue's office"
  homepage "https://github.com/johnny-code-champion/doorman"
  version "1.1.0"

  on_macos do
    on_arm do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.1.0/doorman-v1.1.0-darwin-arm64.tar.gz"
      sha256 "eaf53d35f767b592f61ca8c3c7b84f069f25466c992ad49e0c2e91d0d2ab90be"
    end
    on_intel do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.1.0/doorman-v1.1.0-darwin-amd64.tar.gz"
      sha256 "9499800a7f6bba8acae4d7e90e1daaa6630a9cad9948a66bfee42894ea73760b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.1.0/doorman-v1.1.0-linux-arm64.tar.gz"
      sha256 "e472319a206b425b8b05905b62b001a5e82d2f39b5fa798ba95b8dca4e0979f3"
    end
    on_intel do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.1.0/doorman-v1.1.0-linux-amd64.tar.gz"
      sha256 "184de77aafc1ea1b7ee7defa9c2f7098ba6f32a106fb2568c89fd0a46acd09d7"
    end
  end

  def install
    binary = Dir["doorman-*"].first
    bin.install binary => "doorman"
  end

  test do
    assert_match "doorman 1.1.0", shell_output("#{bin}/doorman --version")
  end
end
