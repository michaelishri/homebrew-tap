class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.12.0/exmd-darwin-arm64.tar.gz"
      sha256 "6e4407550b6b31c8491583ed79c93e97664dfd34d81dcdc8d80fa9e3dd39ceea"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.12.0/exmd-darwin-amd64.tar.gz"
      sha256 "522ae8d254c046f81e843e9c7c9db11672e0930006331d471d08b9417a022fab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.12.0/exmd-linux-arm64.tar.gz"
      sha256 "d044fa1e97ed4fd0faa73f2c6c813b919215bb81a30ca1448b93fc86eb89feb7"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.12.0/exmd-linux-amd64.tar.gz"
      sha256 "b886a11c4e6e32fd56dedf27730897d7386f93aea5bba55a87ac651c20540b51"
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
