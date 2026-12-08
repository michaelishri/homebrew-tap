class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.0.0/exmd-darwin-arm64.tar.gz"
      sha256 "e4750bc698e1d5a44c224f2b179def6055dab026714ff57529cd4336545a9923"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.0.0/exmd-darwin-amd64.tar.gz"
      sha256 "b39a090076c0250e2ec620ea41807e210c2ec1c27ef5c5afc4003c304684ff79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.0.0/exmd-linux-arm64.tar.gz"
      sha256 "efec86e2ff7c091c81d52e8c94fdb3f57a70dd5d57dc1a288accc7da22f7aa20"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.0.0/exmd-linux-amd64.tar.gz"
      sha256 "f0d1deec50975795e4fe86dbfa49927dac759ece8b801e9853727da85fa71fed"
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
