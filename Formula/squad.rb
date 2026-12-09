# Release template: dist/homebrew/render.py fills every @...@ placeholder.
# Rendered as an artifact only; publishing a tap requires the owner's decision.
class Squad < Formula
  desc "Several OpenRouter models write a PRD for your idea, then one combines them"
  homepage "https://github.com/shoemoney/squad"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shoemoney/squad/archive/refs/tags/v1.0.1.tar.gz"
      sha256 "e9108eae57644091558ce8f95f1d86f6d7dcc89d69e8d532c1b8e2fc275ff559"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shoemoney/squad/releases/download/v1.0.0/squad-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0a0c939046b3ccc33e3067e07be5bf98e5b325176b2d2be00c032fa7e783bcde"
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
