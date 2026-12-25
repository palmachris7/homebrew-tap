class Books < Formula
  desc "Terminal EPUB & PDF reader with Text, Zen (RSVP), and Kitty/MuPDF Graphic modes"
  homepage "https://github.com/palmachris7/books"
  url "https://github.com/palmachris7/books/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "e5651ed78390505380d66c7ad7a017f65c40eb12eac4ea8389adc7650610678c"
  license "AGPL-3.0-or-later"

  # Apple Silicon macOS: prebuilt binary from GitHub Release (no compiling needed).
  on_macos do
    on_arm do
      url "https://github.com/palmachris7/books/releases/download/v0.1.0/books-v0.1.0-arm64.tar.gz"
      sha256 "4c12dcf03dd88b3b4944bcb386993415f26db8e7c3aba3ef7c6c04a81f5f455c"
    end

    on_intel do
      depends_on "rust" => :build
    end
  end

  on_linux do
    depends_on "rust" => :build
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "books"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match "books", shell_output("#{bin}/books --version")
  end
end
