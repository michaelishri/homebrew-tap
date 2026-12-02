class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v1.0.0/exmd-darwin-arm64.tar.gz"
      sha256 "b5b90e082e0bc0491fe238b084d3d921a534746328a084d55e79c5c39adb8ac6"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v1.0.0/exmd-darwin-amd64.tar.gz"
      sha256 "dbd44123d92f39bd6955b6c61554dd3389450c539aed0036b72c0a5befc23d0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v1.0.0/exmd-linux-arm64.tar.gz"
      sha256 "61dc048eb4fac9ef94a5ee74b35a15fed9cf8b78123d7a13ced94a8e616eadfe"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v1.0.0/exmd-linux-amd64.tar.gz"
      sha256 "d99853bf830f48e81b14e1d9118eeba931d1207f62b10084ba928a35401a78fb"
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
