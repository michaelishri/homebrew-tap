class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.1.0/exmd-darwin-arm64.tar.gz"
      sha256 "c0ec4f43644688187c7a9b16424e523ccc9f19bda16ac38351a82565ff3e73cb"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.1.0/exmd-darwin-amd64.tar.gz"
      sha256 "412081583e2f94120d08a7c16fb03eef210d72db02ef900515ef2728969072e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.1.0/exmd-linux-arm64.tar.gz"
      sha256 "1d47edf8eea6f4496e83c20be1def1a8b70e7c14a47e116cbbca22fcc1ec5c32"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.1.0/exmd-linux-amd64.tar.gz"
      sha256 "7bfb47c699990fd6bdfc41c01c36862c0364f3111559fdc8b21c49e69b445322"
    end
  end

  def install
    bin.install "exmd"
  end

  test do
    runbook = testpath/"runbook.md"
    runbook.write <<~MARKDOWN
      ---
      type: runbook
      title: Homebrew test
      ---

      # Example runbook
    MARKDOWN

    assert_match "no issues", shell_output("#{bin}/exmd check #{runbook}")
  end
end
