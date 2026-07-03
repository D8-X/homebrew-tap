class D8x < Formula
  desc "CLI for provisioning, deploying, and managing D8X trader backend infrastructure"
  homepage "https://github.com/D8-X/d8x-cli"
  version "1.4.35"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/D8-X/d8x-cli/releases/download/v1.4.35/d8x-macos-arm64.tar.gz"
      sha256 "0d57063c7012c426d6292c8b1edf62e62cf922851e057899e285d47f66d31f6a"
    else
      url "https://github.com/D8-X/d8x-cli/releases/download/v1.4.35/d8x-macos-amd64.tar.gz"
      sha256 "921a1eb21726438d66d83a5229f813c5f7a2f4e7ff40597ebdf07a446e34c75e"
    end
  end

  on_linux do
    url "https://github.com/D8-X/d8x-cli/releases/download/v1.4.35/d8x-linux-amd64.tar.gz"
    sha256 "be2bb635b6243eb21d997f9493a5629b92ba58fa495e953600990655e785d216"
  end

  def install
    bin.install "d8x"
  end

  test do
    system "#{bin}/d8x", "--version"
  end
end
