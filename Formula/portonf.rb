class Portonf < Formula
  desc "Cross-platform Rust TUI to inspect active ports, detect developer projects, and safely stop processes"
  homepage "https://github.com/eemirhanzeyrek/portonf"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/portonf/releases/download/v0.5.1/portonf-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "481803541ce3d716a6ba75ae7dd81879628f3c1c723c4bc2580cfefde0f64d63"
    else
      url "https://github.com/eemirhanzeyrek/portonf/releases/download/v0.5.1/portonf-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "dc58ef7d2835e7be5286ac7ef87ec0fb74f853d772a8f5479a94ac8d842b6bb8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/portonf/releases/download/v0.5.1/portonf-v0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f9c92618802e7e47d65d88ca97afb8af11d807f8904604f66f0e866ef0ace8b2"
    else
      url "https://github.com/eemirhanzeyrek/portonf/releases/download/v0.5.1/portonf-v0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3b52737324c88b7155499a7d89a1211687f08fa7403c6ee91c92670ca09e7c6"
    end
  end

  def install
    bin.install "portonf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/portonf --version")
  end
end
