# Release template: dist/homebrew/render.py fills every @...@ placeholder.
# Rendered as an artifact only; publishing a tap requires the owner's decision.
class Squad < Formula
  desc "Terminal chat room for multiple language models through OpenRouter"
  homepage "https://github.com/shoemoney/squad"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shoemoney/squad/archive/refs/tags/v0.8.0.tar.gz"
      sha256 "51472dd44169cfe974606c31a62a09d7245fee5e8fd9d14cc7abfd2decfbb547"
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
