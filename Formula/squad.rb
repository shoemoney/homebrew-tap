# Release template: dist/homebrew/render.py fills every @...@ placeholder.
# Rendered as an artifact only; publishing a tap requires the owner's decision.
class Squad < Formula
  desc "Terminal chat room for multiple language models through OpenRouter"
  homepage "https://github.com/shoemoney/squad"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shoemoney/squad/releases/download/v0.7.0/squad-cli-aarch64-apple-darwin.tar.xz"
      sha256 "d37f679dde4afc211405d05a40d792235652b30f56e54c15801b833f4ea097a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shoemoney/squad/releases/download/v0.7.0/squad-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5555dbce951cf8994307a860679c2ab88f606fc1cf274a45ffe225ea75d70b52"
    end
  end

  def install
    bin.install "squad"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/squad --version")
    assert_match "doctor", shell_output("#{bin}/squad --help")
  end
end
