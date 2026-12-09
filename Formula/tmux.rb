class Tmux < Formula
  desc "Tmux terminal multiplexer with the io256 PTY reader"
  homepage "https://github.com/ZHDI-1/tmux"
  version "3.9-io256.4"
  license "ISC"
  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/ZHDI-1/tmux/releases/download/v3.9-io256.4/tmux-io256-v3.9-io256.4-macos-arm64.tar.gz"
    sha256 "28d5791553c3d0bf935eb47a409bdc40d2a87515b9ca61f0216a91723b3afd3c"
  end

  on_intel do
    url "https://github.com/ZHDI-1/tmux/releases/download/v3.9-io256.4/tmux-io256-v3.9-io256.4-macos-x86_64.tar.gz"
    sha256 "74419312b177e85ce7e16b5afed075c02bf43fc9b6a53e53a96fe8f0f58b9af9"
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
