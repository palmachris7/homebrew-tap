class Komodomon < Formula
  desc "Apple Silicon performance, thermal, power, and fan monitor TUI"
  homepage "https://github.com/palmachris7/komodomon"
  url "https://github.com/palmachris7/komodomon/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "9a537e2c9745444e0fafd05a40e3aa961a1aea446b3e3f3e1891547c08fb0a60"
  license "MIT"
  depends_on :macos

  # Apple Silicon: prebuilt binary from GitHub Release (no compiling needed).
  on_arm do
    url "https://github.com/palmachris7/komodomon/releases/download/v0.1.3/komodomon-v0.1.3-arm64.tar.gz"
    sha256 "bf9abb730942304ed3bee95bcb1f81d2091d06de325fe843da700f73f4a5eba5"
  end

  on_intel do
    depends_on "rust" => :build
  end

  def install
    if Hardware::CPU.arm?
      bin.install "komodomon"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match "komodomon", shell_output("#{bin}/komodomon --version")
  end
end
