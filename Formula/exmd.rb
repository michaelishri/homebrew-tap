class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.3.0/exmd-darwin-arm64.tar.gz"
      sha256 "26815d5feaeeece7e43d777018ae8e8e556a10a199ff0071369d5078e7e6f38e"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.3.0/exmd-darwin-amd64.tar.gz"
      sha256 "9c3e67173540e3c554612c6af752e57b140448afb8d1c1edd6f7976a39a54564"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.3.0/exmd-linux-arm64.tar.gz"
      sha256 "788fec6eb4ce21ecdbdcfddace286415e7f9cdfd3cd951e63dc88a0bce874aba"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.3.0/exmd-linux-amd64.tar.gz"
      sha256 "c194e368648383a19de578d24a904fb1d5df2b56476eded10869717248e41b3a"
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
