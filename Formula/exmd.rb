class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.2.1/exmd-darwin-arm64.tar.gz"
      sha256 "1df781b7f948708b3a82f924a93171828732e479336b3c98633fa65f9fb5f348"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.2.1/exmd-darwin-amd64.tar.gz"
      sha256 "8cb946de7e45fe1d96d1b4ec206b4e1e08dcb08753b98097397aee4d467c6676"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.2.1/exmd-linux-arm64.tar.gz"
      sha256 "a5a0e8b2e94333868a500b4355f9e7e4ff21eebbaedf8274c99e6c28e491c3e4"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.2.1/exmd-linux-amd64.tar.gz"
      sha256 "768f72198351ceee366c415c06aaaf1b6f6d4349626a8f7fab458eb2737fda66"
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
