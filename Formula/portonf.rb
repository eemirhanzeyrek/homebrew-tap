class Portonf < Formula
  desc "Cross-platform Rust TUI to inspect active ports, detect developer projects, and safely stop processes"
  homepage "https://github.com/eemirhanzeyrek/portonf"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/portonf/releases/download/v0.5.0/portonf-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "f1d263f9e7b3afed5a46d949ce44cc1f0775ed79c37ec44964102eb425168825"
    else
      url "https://github.com/eemirhanzeyrek/portonf/releases/download/v0.5.0/portonf-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "533ba14ce157c7845bbe809d1880c1a9ddb71dba1920d3158e80a3d34bf259b0"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/eemirhanzeyrek/portonf/releases/download/v0.5.0/portonf-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "38345dac05e733017c9659f7dacb53d796a97ddd03224e4aa5df38f1bd82af96"
    end
  end

  def install
    bin.install "portonf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/portonf --version")
  end
end
