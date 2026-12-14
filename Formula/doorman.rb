class Doorman < Formula
  desc "Terminal occupancy check for Adam Bellevue's office"
  homepage "https://github.com/johnny-code-champion/doorman"
  version "1.2.0"

  on_macos do
    on_arm do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.2.0/doorman-v1.2.0-darwin-arm64.tar.gz"
      sha256 "8ecfac6121cca38957e41898b7661a59f093d5639f06af3c20b460b0a753a01c"
    end
    on_intel do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.2.0/doorman-v1.2.0-darwin-amd64.tar.gz"
      sha256 "6c02cd1325db53bbb26ca4d06d44c559678a7c8c216dc703f01689ce1e76800c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.2.0/doorman-v1.2.0-linux-arm64.tar.gz"
      sha256 "bc38fc5a58c96544955047fea23cf2173fa576d1a95d9e841d918993006a456e"
    end
    on_intel do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.2.0/doorman-v1.2.0-linux-amd64.tar.gz"
      sha256 "2ef55ed564e1e71a8d5f98b935a688f7b8a77340b30865d8e8b28aa63ebe2e1b"
    end
  end

  def install
    binary = Dir["doorman-*"].first
    bin.install binary => "doorman"
  end

  test do
    assert_match "doorman 1.2.0", shell_output("#{bin}/doorman --version")
  end
end
