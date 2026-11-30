class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.9.0/exmd-darwin-arm64.tar.gz"
      sha256 "4cafe8dd439cf7fe2349bf3bbee364600908a5e6fec65eae45ef7d6ec8df5ccf"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.9.0/exmd-darwin-amd64.tar.gz"
      sha256 "64b45b8626c3a2edcda9c5492a92e17575ca36a26430325d6462a7820e829b93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.9.0/exmd-linux-arm64.tar.gz"
      sha256 "a14f4d45ce0d625b2ed8fd11a80c639432360b9bbb8b1e30e6ca740f5aa3f7c2"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.9.0/exmd-linux-amd64.tar.gz"
      sha256 "8dcc8b860982869a44f4b1b58fbf45c6cb3d24f462454fad17f9673a0078b9cc"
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
