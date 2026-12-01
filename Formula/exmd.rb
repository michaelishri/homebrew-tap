class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.10.0/exmd-darwin-arm64.tar.gz"
      sha256 "cebee5978dde85207e03cf1ec45f835f212dfd6aa4b9ace432480cdd5736d163"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.10.0/exmd-darwin-amd64.tar.gz"
      sha256 "6fab8a83144695f13e851f1d28eb38ff7541f7e9f331c05ca1c639e5ba56e95a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.10.0/exmd-linux-arm64.tar.gz"
      sha256 "126b839ed6a00082d930b81bbc096d47498a168f563f4c9d16c196fe5fd3329d"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.10.0/exmd-linux-amd64.tar.gz"
      sha256 "3098c5b8e7544702cd6864dfdf6231ba2417e1a612a0e8ab33e9381c99096d92"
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
