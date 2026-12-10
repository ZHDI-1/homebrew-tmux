class Tmux < Formula
  desc "Tmux terminal multiplexer with the io256 PTY reader"
  homepage "https://github.com/ZHDI-1/tmux"
  version "3.9-io256.5"
  license "ISC"
  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/ZHDI-1/tmux/releases/download/v3.9-io256.5/tmux-io256-v3.9-io256.5-macos-arm64.tar.gz"
    sha256 "e54101165a3599940fc44d58bbb860cd92b188e015d012d89589b8e18c1e7727"
  end

  on_intel do
    url "https://github.com/ZHDI-1/tmux/releases/download/v3.9-io256.5/tmux-io256-v3.9-io256.5-macos-x86_64.tar.gz"
    sha256 "9e907c2fbb6a346f5e179114467016ab4285052ef5b1e54d8889365099378c67"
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
