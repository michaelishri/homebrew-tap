class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.16.0/exmd-darwin-arm64.tar.gz"
      sha256 "c5fb0d7ea3c85f8df63999b3cd6f5d881bc4e316b1c576d7a3562351ac6e07a7"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.16.0/exmd-darwin-amd64.tar.gz"
      sha256 "242519d3d31d698fa3ee7068709380bd7083b8c2623ad0e2d738ccc1688e8f3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.16.0/exmd-linux-arm64.tar.gz"
      sha256 "81edee09bf708532013a2550fa48c4dcc0fa74b935429294ed893590c00c5b8d"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.16.0/exmd-linux-amd64.tar.gz"
      sha256 "feb387a02373172955c8b52473d5ebb68cbdb6aef51152af5cc57b766c02ceaa"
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
