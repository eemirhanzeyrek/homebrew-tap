class Untag < Formula
  desc "Fast, zero-dependency metadata stripper with an interactive TUI and CLI"
  homepage "https://github.com/eemirhanzeyrek/untag"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.3.0/untag_0.3.0_darwin_arm64.tar.gz"
      sha256 "72841652a7f70fd912e7b58c535b24ed58992954b190a157b51c912351f17a15"
    else
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.3.0/untag_0.3.0_darwin_amd64.tar.gz"
      sha256 "71f8188538247af3805c4a2bb78c4b74dad7cddb5b7bab0ab38a9c197d76c4dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.3.0/untag_0.3.0_linux_arm64.tar.gz"
      sha256 "bbce5c9a2b5baa93a15450e9d22551d7b37afbc75624b5527750dba111966396"
    else
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.3.0/untag_0.3.0_linux_amd64.tar.gz"
      sha256 "5fa4e3c01100d9d09fb9cd893768efe5b70cc9d571f986a5b057c8279cf3bcb7"
    end
  end

  def install
    bin.install "untag"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/untag --version")
  end
end
