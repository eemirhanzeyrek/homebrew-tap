class Packtra < Formula
  desc "Lightweight, cross-platform terminal UI for monitoring live per-process network traffic"
  homepage "https://github.com/eemirhanzeyrek/packtra"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.3.0/packtra-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "40d0b91e4c6fb420a51d7c4e99d4b2314412cc71c7b39614658e08a622fafc14"
    else
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.3.0/packtra-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "c82904a56719fdd082fcd079bb98da695a47511f0023d79782b73cdd72218397"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.3.0/packtra-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "58f029ab6509aafb4e7ec723b04daa03a433ce8698b42b0fc45ab952d9af0cad"
    else
      url "https://github.com/eemirhanzeyrek/packtra/releases/download/v0.3.0/packtra-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8920a6ac375cc032e62d4c39d6baacf68afc3ce2c91139de1ad21ffe200fcab0"
    end
  end

  def install
    bin.install "packtra"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/packtra --version")
  end
end
