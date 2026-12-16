class Tmux < Formula
  desc "Tmux terminal multiplexer with the io256 PTY reader"
  homepage "https://github.com/ZHDI-1/tmux"
  version "3.9-io256.8"
  license "ISC"
  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/ZHDI-1/tmux/releases/download/v3.9-io256.8/tmux-io256-v3.9-io256.8-macos-arm64.tar.gz"
    sha256 "fc20b205fd4d3320432b605aa60f501d64c3407ad3e301d59d66c025ec43c570"
  end

  on_intel do
    url "https://github.com/ZHDI-1/tmux/releases/download/v3.9-io256.8/tmux-io256-v3.9-io256.8-macos-x86_64.tar.gz"
    sha256 "9d40835262e4a80e3acecbce97c2afb4cf8d90db79b6f2bed45d87fd5cea71ad"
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
