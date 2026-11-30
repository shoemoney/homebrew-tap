# Release template: dist/homebrew/render.py fills every @...@ placeholder.
# Rendered as an artifact only; publishing a tap requires the owner's decision.
class Squad < Formula
  desc "Terminal chat room for multiple language models through OpenRouter"
  homepage "https://github.com/shoemoney/squad"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/shoemoney/squad/releases/download/v0.5.0/squad-cli-aarch64-apple-darwin.tar.xz"
      sha256 "4d03797ccc4b3630e2a5932520771df14b89fb97206be1ae038439ae77f114bb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/shoemoney/squad/releases/download/v0.5.0/squad-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0aed33f712fd100b774ee5d72df2ed4655ad82694de241b73c97d54d880d1694"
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
