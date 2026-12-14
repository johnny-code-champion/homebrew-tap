class Doorman < Formula
  desc "Office occupancy for a small office"
  homepage "https://github.com/johnny-code-champion/doorman"
  version "1.0.3"

  on_macos do
    on_arm do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.0.3/doorman-v1.0.3-darwin-arm64.tar.gz"
      sha256 "bf5867f78395fc5110d91a2af7aa1735ae8cfafea424108fc66c2708acf8360f"
    end
    on_intel do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.0.3/doorman-v1.0.3-darwin-amd64.tar.gz"
      sha256 "3a5bc74258d532e2270e565685ebb4f105b9efeb941605c2352071e5d5adfebe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.0.3/doorman-v1.0.3-linux-arm64.tar.gz"
      sha256 "b8f1bc843dc8643f0ed34e4c9c1081d87f06c9e0ad4098eef79953ef04be2568"
    end
    on_intel do
      url "https://github.com/johnny-code-champion/doorman/releases/download/v1.0.3/doorman-v1.0.3-linux-amd64.tar.gz"
      sha256 "3537c3be95b3294ceeb24b5f4c387d446afcab536f10e4d17a7a272696c10bbb"
    end
  end

  def install
    binary = Dir["doorman-*"].first
    bin.install binary => "doorman"
  end

  test do
    assert_match "doorman 1.0.3", shell_output("#{bin}/doorman --version")
  end
end
