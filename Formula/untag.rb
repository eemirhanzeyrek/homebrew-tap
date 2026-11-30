class Untag < Formula
  desc "Fast, zero-dependency metadata stripper with an interactive TUI and CLI"
  homepage "https://github.com/eemirhanzeyrek/untag"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.0/untag_0.4.0_darwin_arm64.tar.gz"
      sha256 "1e309a52909212056f8e2f380694cc135dd3cb85cea8e5959c88eb083c1c2148"
    else
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.0/untag_0.4.0_darwin_amd64.tar.gz"
      sha256 "8ef19e53818869b06e5579b46b326b1b2dc36d8dbf82c299fc47d324db14e041"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.0/untag_0.4.0_linux_arm64.tar.gz"
      sha256 "af53292fbf94fcc148f5450d226dbde76aebf93fc31fa3fcb7214a132e1bc1ea"
    else
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.0/untag_0.4.0_linux_amd64.tar.gz"
      sha256 "70ec77a516a5c04ca36fe364ed1b9fc82dd2c155bac98ea1fd1a9bb4830c918c"
    end
  end

  def install
    bin.install "untag"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/untag --version")
  end
end
