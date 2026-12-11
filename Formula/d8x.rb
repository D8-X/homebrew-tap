class D8x < Formula
  desc "CLI for provisioning, deploying, and managing D8X trader backend infrastructure"
  homepage "https://github.com/D8-X/d8x-cli"
  version "1.5.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/D8-X/d8x-cli/releases/download/v1.5.0/d8x-macos-arm64.tar.gz"
      sha256 "86671b05ca81ba332ff87fc049b6be24acbfe87cb925cce386efbd37e77fb28d"
    else
      url "https://github.com/D8-X/d8x-cli/releases/download/v1.5.0/d8x-macos-amd64.tar.gz"
      sha256 "2be39b3eeec699d79e0a019b0e3e2a5fda8cfa09280e68fa5d6b1cf2f6ab834e"
    end
  end

  on_linux do
    url "https://github.com/D8-X/d8x-cli/releases/download/v1.5.0/d8x-linux-amd64.tar.gz"
    sha256 "bfe90584a2170bb1d1ce952f0bfff06c76f20ba108a7e70c96a6cd3fb408c3bd"
  end

  def install
    bin.install "d8x"
  end

  test do
    system "#{bin}/d8x", "--version"
  end
end
