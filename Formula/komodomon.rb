class Komodomon < Formula
  desc "Apple Silicon performance, thermal, power, and fan monitor TUI"
  homepage "https://github.com/palmachris7/komodomon"
  url "https://github.com/palmachris7/komodomon/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "ddbc6597f58e301481d9ebdd2bed9f37b37dc9fb0cf07ccc4bb6e155d2a134e3"
  license "MIT"
  depends_on :macos

  # Apple Silicon: prebuilt binary from GitHub Release (no compiling needed).
  on_arm do
    url "https://github.com/palmachris7/komodomon/releases/download/v0.1.4/komodomon-v0.1.4-arm64.tar.gz"
    sha256 "833011530549e41201898db8c3148ffdff479a36c450ea687bf135ac24ae25d0"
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
