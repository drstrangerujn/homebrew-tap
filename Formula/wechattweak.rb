class Wechattweak < Formula
  desc "Clone-first WeChat tweaker for 4.2.x & 3.x (anti-revoke, multi-instance, block auto-update)"
  homepage "https://github.com/drstrangerujn/WeChatTweak-Next"
  url "https://github.com/drstrangerujn/WeChatTweak-Next/releases/download/v0.1.0/wechattweak-v0.1.0-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "beac0aa011fd50fdf434721f3d34244f21c1d63bf7ba1581a27172d1235d190d"
  license "AGPL-3.0-only"

  depends_on :macos

  def install
    bin.install "wechattweak"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/wechattweak --version")
    assert_match "270692", shell_output("#{bin}/wechattweak versions")
  end
end
