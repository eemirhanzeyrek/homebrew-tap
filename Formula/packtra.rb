class Packtra < Formula
  desc "Lightweight, cross-platform terminal UI for monitoring live per-process network traffic"
  homepage "https://github.com/eemirhanzeyrek/packtra"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.3.1/packtra-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "8789d9c8242abced124b4c010fcfde6ac20ee0afdab9c67dbde394112369da55"
    else
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.3.1/packtra-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "34e38aa4fb3ed8784a8ec5be4f994cfaa0c4094978f8d34627e244d63c14e0c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.3.1/packtra-v0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e1c34a900f96a2a194a2c754ef453c694bcea1d3ed4714466b496d767d7e116"
    else
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.3.1/packtra-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d6594b784d0b04bab519c6d6f11b1cb9895d57adfa5eae487d5d3d069ab4686"
    end
  end

  def install
    bin.install "packtra"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/packtra --version")
  end
end
