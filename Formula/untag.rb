class Untag < Formula
  desc "Fast, zero-dependency metadata stripper with an interactive TUI and CLI"
  homepage "https://github.com/eemirhanzeyrek/untag"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.1/untag_0.4.1_darwin_arm64.tar.gz"
      sha256 "574fa9792d570cd8d9b016e2bf06929989a2f86b51418d9a6968f15ee7403f2d"
    else
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.1/untag_0.4.1_darwin_amd64.tar.gz"
      sha256 "5626f97cdc17dfcd9288de8c2e1176dc57a007ad9cb568750f3d2d562ded5b64"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.1/untag_0.4.1_linux_arm64.tar.gz"
      sha256 "f967b9b5d58dbe777af6c8c0e9e41a7e2300c0c77e0da79ad5672ebf070ff5a9"
    else
      url "https://github.com/eemirhanzeyrek/untag/releases/download/v0.4.1/untag_0.4.1_linux_amd64.tar.gz"
      sha256 "40f5aba57ed7cb4eb401ffe6ae4808b26e93b48f28199e68adeac476540b04e7"
    end
  end

  def install
    bin.install "untag"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/untag --version")
  end
end
