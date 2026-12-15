class Tmux < Formula
  desc "Tmux terminal multiplexer with the io256 PTY reader"
  homepage "https://github.com/ZHDI-1/tmux"
  version "3.9-io256.7"
  license "ISC"
  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/ZHDI-1/tmux/releases/download/v3.9-io256.7/tmux-io256-v3.9-io256.7-macos-arm64.tar.gz"
    sha256 "e287734adfdb4dac7fc2671ceffd425b07d911f158dd38ef1aaf130d125ab41e"
  end

  on_intel do
    url "https://github.com/ZHDI-1/tmux/releases/download/v3.9-io256.7/tmux-io256-v3.9-io256.7-macos-x86_64.tar.gz"
    sha256 "a0e99208491aec61a008d1ef6b6d1ea387e9a772353d6d3fe853731ef6173007"
  end

  def install
    bin.install "tmux"
    man1.install "tmux.1"
    pkgshare.install "licenses"
  end

  test do
    assert_match "tmux ", shell_output("#{bin}/tmux -V")
  end
end
