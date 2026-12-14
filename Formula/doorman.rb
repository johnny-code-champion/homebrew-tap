class Doorman < Formula
  desc "Terminal occupancy check for Adam Bellevue's office"
  homepage "https://github.com/johnny-code-champion/doorman"
  version "1.0.4"

  on_macos do
    on_arm do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.0.4/doorman-v1.0.4-darwin-arm64.tar.gz"
      sha256 "d084f01bf0d046737a7c1bc1a08867673fd6251301c83fba3c77fd1fc4b68d2b"
    end
    on_intel do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.0.4/doorman-v1.0.4-darwin-amd64.tar.gz"
      sha256 "61c9a880cd8e00cf38cfd2e5887f042930fb62fb09e8a335f853780ef7980a2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.0.4/doorman-v1.0.4-linux-arm64.tar.gz"
      sha256 "ba28bd7e492c1e7b5b634c34468dfd14cf38800dc8a6910a2c4bca304040395f"
    end
    on_intel do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.0.4/doorman-v1.0.4-linux-amd64.tar.gz"
      sha256 "4ce31e1ca48abbecdf29646815c17bf7a50e524da715a3a91ff2ef85799e65ec"
    end
  end

  def install
    binary = Dir["doorman-*"].first
    bin.install binary => "doorman"
  end

  test do
    assert_match "doorman 1.0.4", shell_output("#{bin}/doorman --version")
  end
end
