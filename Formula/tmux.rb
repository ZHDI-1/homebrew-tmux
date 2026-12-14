class Tmux < Formula
  desc "Tmux terminal multiplexer with the io256 PTY reader"
  homepage "https://github.com/ZHDI-1/tmux"
  version "3.9-io256.6"
  license "ISC"
  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/ZHDI-1/tmux/releases/download/v3.9-io256.6/tmux-io256-v3.9-io256.6-macos-arm64.tar.gz"
    sha256 "e38f4c93197797570d27d50c1f4757a0d7a8f4c850824468f6b143a90780b037"
  end

  on_intel do
    url "https://github.com/ZHDI-1/tmux/releases/download/v3.9-io256.6/tmux-io256-v3.9-io256.6-macos-x86_64.tar.gz"
    sha256 "bbfdc9123f1931083f3d4e90f20ce754b64b44e81175768cf0f0674e21c7494d"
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
