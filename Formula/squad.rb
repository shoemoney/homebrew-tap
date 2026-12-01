# Release template: dist/homebrew/render.py fills every @...@ placeholder.
# Rendered as an artifact only; publishing a tap requires the owner's decision.
class Squad < Formula
  desc "Terminal chat room for multiple language models through OpenRouter"
  homepage "https://github.com/shoemoney/squad"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shoemoney/squad/releases/download/v0.6.0/squad-cli-aarch64-apple-darwin.tar.xz"
      sha256 "480d383f6277761dea2fbe9460dc4d0b7bccc87b21fc3b4e77c1eee797f1337a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shoemoney/squad/releases/download/v0.6.0/squad-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d7de6c9394f24e5eca1adedb98e17a97f625fae781dd6fdd6f6a694428075697"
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
