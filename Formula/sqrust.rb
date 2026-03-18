class Sqrust < Formula
  desc "Fast SQL linter written in Rust — 300 rules, single binary, no Python required"
  homepage "https://github.com/nafistiham/SQRust"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nafistiham/SQRust/releases/download/v0.1.1/sqrust-aarch64-apple-darwin.tar.gz"
      sha256 "aab76c91b5dfb75d285053b424891695541947bdf70a40d64bc610f8f9bea37c"
    else
      url "https://github.com/nafistiham/SQRust/releases/download/v0.1.1/sqrust-x86_64-apple-darwin.tar.gz"
      sha256 "e3827ea8399fff8efb5e3cbbd92dac2b41d485f9b6c450bfceb1013eab7a1bcd"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/nafistiham/SQRust/releases/download/v0.1.1/sqrust-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad247218b95e56441c1be239e7282670a26072d4c37c576eb0fc417d6eaa2ad3"
    end
  end

  def install
    bin.install "sqrust"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sqrust --version")
  end
end
