class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.11.0/exmd-darwin-arm64.tar.gz"
      sha256 "5cf8cfc2eacb4d1238ff490ed89d30368095fca72ab1d289bd058eb38b54bc6f"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.11.0/exmd-darwin-amd64.tar.gz"
      sha256 "9f4ca5cb99127981477baac2adfb3fa1a6a60584a9067fd905c05b0907319258"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.11.0/exmd-linux-arm64.tar.gz"
      sha256 "646461ffe54b700ed50e4dbd0e93c17fdd54ca40208db0ca24aba02cc7e695e1"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.11.0/exmd-linux-amd64.tar.gz"
      sha256 "f7d0f39f5f5e73b8f75cb5731508934228b6ca6d442d0802706ff8799f7848b8"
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
