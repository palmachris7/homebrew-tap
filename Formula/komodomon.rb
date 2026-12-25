class Komodomon < Formula
  desc "Apple Silicon performance, thermal, power, and fan monitor TUI"
  homepage "https://github.com/palmachris7/komodomon"
  url "https://github.com/palmachris7/komodomon/archive/refs/tags/v0.1.6.tar.gz"
  sha256 "3d1753c4f80240c56796316e4a3669ab565ea1e4987f409ecf8defe75f6c333d"
  license "MIT"
  depends_on :macos

  # Apple Silicon: prebuilt binary from GitHub Release (no compiling needed).
  on_arm do
    url "https://github.com/palmachris7/komodomon/releases/download/v0.1.6/komodomon-v0.1.6-arm64.tar.gz"
    sha256 "1c61ca3c83598438a79dd50a93d89ffa57eec7e27f3a4d248dbeda9a99312264"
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
