class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.3.1/exmd-darwin-arm64.tar.gz"
      sha256 "5bd4daf100b2c84ca77f7a28e2efc80d3173f81086ff4a1487a619dd90e43b86"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.3.1/exmd-darwin-amd64.tar.gz"
      sha256 "67b7a2477a953dc03ba6f58e68c647eb2b52431911bd3a87de12a9706e713a6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.3.1/exmd-linux-arm64.tar.gz"
      sha256 "bbddf016c0f65f4482a97eb39f4564183b8c5e288bc02f2f94f10f04502cc9c9"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.3.1/exmd-linux-amd64.tar.gz"
      sha256 "550e7f4cc0e7d889365849bff5b3612d3a2ae0365b381fccb9951768fc5048d7"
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
