class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.15.0/exmd-darwin-arm64.tar.gz"
      sha256 "60ec54c9ecea1f467fe5a023957dfae957a6332741995e8883818f7625c5c28f"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.15.0/exmd-darwin-amd64.tar.gz"
      sha256 "93cb8a25d66daee4c2f64b99bee53839574ab1ada7bd68143fe8c62081e94cd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.15.0/exmd-linux-arm64.tar.gz"
      sha256 "3a01ce588bf3d209a59b7cb0c69392b30d7631eb2e416029fdb9a2aa1a4cc032"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.15.0/exmd-linux-amd64.tar.gz"
      sha256 "932bcfd52b177fdc901a99b96b67285a84c219a78c4e15d40f766eefe4e1ccac"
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
