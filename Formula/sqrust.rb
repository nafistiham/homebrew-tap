class Sqrust < Formula
  desc "Fast SQL linter written in Rust — single binary, no Python required"
  homepage "https://github.com/nafistiham/SQRust"
  version "0.1.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nafistiham/SQRust/releases/download/v0.1.3/sqrust-aarch64-apple-darwin.tar.gz"
      sha256 "dc9269b076aace920362b87f4d88538d882fd17c77a08c0ae242a354a4399907"
    else
      url "https://github.com/nafistiham/SQRust/releases/download/v0.1.3/sqrust-x86_64-apple-darwin.tar.gz"
      sha256 "327a39cd36c931230801f56069111e72e454934e1198c56d7686ebfb43d2575e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/nafistiham/SQRust/releases/download/v0.1.3/sqrust-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f83fe0d34473abe5be960e1f63f3408871b816d46814f3d69d7c642ff4a4d7c"
    end
  end

  def install
    bin.install "sqrust"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sqrust --version")
  end
end
