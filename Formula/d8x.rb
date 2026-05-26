class D8x < Formula
  desc "CLI for provisioning, deploying, and managing D8X trader backend infrastructure"
  homepage "https://github.com/D8-X/d8x-cli"
  version "1.4.32"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/D8-X/d8x-cli/releases/download/v1.4.32/d8x-macos-arm64.tar.gz"
      sha256 "870b0b9eb05356955a72ce096652ffdb826d6eded57e8600ff3a7f4a6a8f040b"
    else
      url "https://github.com/D8-X/d8x-cli/releases/download/v1.4.32/d8x-macos-amd64.tar.gz"
      sha256 "fcef74e3adbe9f7188e7fdcd6bb7faa77704aed19924089486d2923c9a37d183"
    end
  end

  on_linux do
    url "https://github.com/D8-X/d8x-cli/releases/download/v1.4.32/d8x-linux-amd64.tar.gz"
    sha256 "27a80b8db319e5f2a6c2ec90efd8a1fa2ef338e91faf4e87a1df84a1d3ac834f"
  end

  def install
    bin.install "d8x"
  end

  test do
    system "#{bin}/d8x", "--version"
  end
end
