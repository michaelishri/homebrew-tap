class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.9.1/exmd-darwin-arm64.tar.gz"
      sha256 "022971cc62ea35f43eebbb1606683f594b779d8760fb6120570c8f5a0c117d8f"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.9.1/exmd-darwin-amd64.tar.gz"
      sha256 "f0329fe46f2b2e46f344969df2794ea01023eb05932900a69aabfd4126dc9328"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.9.1/exmd-linux-arm64.tar.gz"
      sha256 "83f44fd758da75f18430482721fc970c5d51b8b2a5b7f953e0ea9b0fc4e11cde"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.9.1/exmd-linux-amd64.tar.gz"
      sha256 "4098590e3091f47782e11fcefb03db96a07250f426425bc02bb01327fb7fa410"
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
