class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.14.0/exmd-darwin-arm64.tar.gz"
      sha256 "3f4494b24763571a2f5978cf68f3490abf471decb91f2d7753a9abc044a02ee4"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.14.0/exmd-darwin-amd64.tar.gz"
      sha256 "5f6d04bb737a565bf15a60e83836fdef082c448501e4b134518984ba8c0bb080"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.14.0/exmd-linux-arm64.tar.gz"
      sha256 "c104b8c91680ac6913120fcca8161a7e952c4a1b8f58479c73ee03ebcef656fd"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.14.0/exmd-linux-amd64.tar.gz"
      sha256 "1becf93664467a799a3e4ba7d28e333a4fd112d3e75b999cef70bdd8796f486a"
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
