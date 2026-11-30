class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.8.0/exmd-darwin-arm64.tar.gz"
      sha256 "697be5ead6e592de605809da35acfc0b88910fccff6f9a582ee37f272708d23d"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.8.0/exmd-darwin-amd64.tar.gz"
      sha256 "187b925eebf4946b77030f9fcd0c544e8f03589478d6e5ddd4a3a7b3ad677817"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.8.0/exmd-linux-arm64.tar.gz"
      sha256 "177f732d1f23be990678cee6e2a0295db4941b6a1224a17c0abea5f9e12cf5db"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.8.0/exmd-linux-amd64.tar.gz"
      sha256 "07c9b337e97b151578e78adcaa1add2c7780c84babc762c40a9850de4b6a12de"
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
