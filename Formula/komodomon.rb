class Komodomon < Formula
  desc "Apple Silicon performance, thermal, power, and fan monitor TUI"
  homepage "https://github.com/palmachris7/komodomon"
  url "https://github.com/palmachris7/komodomon/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "3e213c7fa5d5dfb2d97c5c096bcb24586ed0ec759a849bf08944057007d22bb5"
  license "MIT"
  depends_on :macos

  # Apple Silicon: prebuilt binary from GitHub Release (no compiling needed).
  on_arm do
    url "https://github.com/palmachris7/komodomon/releases/download/v0.1.5/komodomon-v0.1.5-arm64.tar.gz"
    sha256 "cb9367d4d9083897042afa046d22fb8489f6b06560fd3e8b157d097e6db2e107"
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
