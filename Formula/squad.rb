# Release template: dist/homebrew/render.py fills every @...@ placeholder.
# Rendered as an artifact only; publishing a tap requires the owner's decision.
class Squad < Formula
  desc "Several OpenRouter models write a PRD for your idea, then one combines them"
  homepage "https://github.com/shoemoney/squad"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shoemoney/squad/releases/download/v1.0.1/squad-cli-aarch64-apple-darwin.tar.xz"
      sha256 "49f99cdd184ae96a99a7ae1ffc72ac9057d413ae9583bde5849b6a87b42f49e2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shoemoney/squad/releases/download/v1.0.1/squad-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "73446a85b879d19587b193732487ce1ec904b330e3a4a4a71eaf9c774580fbde"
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
