class Untag < Formula
  desc "Fast, zero-dependency metadata stripper with an interactive TUI and CLI"
  homepage "https://github.com/eemirhanzeyrek/untag"
  version "0.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.2/untag_0.4.2_darwin_arm64.tar.gz"
      sha256 "b197255f1e11648e78903e62536779c02c92d7e142d84d0d8749c1212f5a13b5"
    else
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.2/untag_0.4.2_darwin_amd64.tar.gz"
      sha256 "763ddae7218c6ac5f673a72181ff5fc7cd35651cab3e62f387914ba660c7b18a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.2/untag_0.4.2_linux_arm64.tar.gz"
      sha256 "b661514c27a9844bca89c53e5dc9e1998699caf9038adaf31ec8585872c02ddd"
    else
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.2/untag_0.4.2_linux_amd64.tar.gz"
      sha256 "e64e7b11a94da4ba59c9e4a907063227f7f5963377fe2b7561a102fad2359d1f"
    end
  end

  def install
    bin.install "untag"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/untag --version")
  end
end
