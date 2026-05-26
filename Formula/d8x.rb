class D8x < Formula
  desc "CLI for provisioning, deploying, and managing D8X trader backend infrastructure"
  homepage "https://github.com/D8-X/d8x-cli"
  version "1.4.31"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/D8-X/d8x-cli/releases/download/v1.4.31/d8x-macos-arm64.tar.gz"
      sha256 "3df7d38e9c580f6f3409e22c38211ecb78c5bce4dd2fd9255f5ad41f8d2467d4"
    else
      url "https://github.com/D8-X/d8x-cli/releases/download/v1.4.31/d8x-macos-amd64.tar.gz"
      sha256 "49da71016ddb6fa36aa6c0c84b8b5cb98a8fec89c46cdfde1739d26876df8301"
    end
  end

  on_linux do
    url "https://github.com/D8-X/d8x-cli/releases/download/v1.4.31/d8x-linux-amd64.tar.gz"
    sha256 "ff3c66855ea88e620998c5e17d186c0b812e6c115c0072e4cf2a8941dea5607d"
  end

  def install
    bin.install "d8x"
  end

  test do
    system "#{bin}/d8x", "--version"
  end
end
