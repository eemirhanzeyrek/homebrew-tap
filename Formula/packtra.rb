class Packtra < Formula
  desc "Lightweight, rootless terminal UI for monitoring live per-process network traffic"
  homepage "https://github.com/eemirhanzeyrek/packtra"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.1.0/packtra-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "a1c4dc99ca9c1ca69b22b021054d98efa46eba54c1bd372e1ace393ff467ba1f"
    else
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.1.0/packtra-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ccc0c066a579300cb8b1cc56d8a2d715436aae0ea960ce457452dfdbef54917a"
    end
  end

  def install
    bin.install "packtra"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/packtra --version")
  end
end
