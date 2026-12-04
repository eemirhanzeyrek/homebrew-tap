class Packtra < Formula
  desc "Lightweight, cross-platform terminal UI for monitoring live per-process network traffic"
  homepage "https://github.com/eemirhanzeyrek/packtra"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.2.0/packtra-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "75e7d3f5737c56b4aaf2e461d8f21e5733b5ead143edf270375b1790bc9f9b2c"
    else
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.2.0/packtra-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "5369f89f21cb355ea756dcd85f2647a3e91bfaaa83b845f9f89b9f815d0f6bb4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.2.0/packtra-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca5baea6693d64767561d2fc873a6ab6ed8f95eb9b1f998559b0f63abc27ef95"
    else
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.2.0/packtra-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2843abc63bd028e677272b72900450ff90e495c0e3574978d55c863982bd9f6d"
    end
  end

  def install
    bin.install "packtra"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/packtra --version")
  end
end
