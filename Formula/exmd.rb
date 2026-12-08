class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.2.0/exmd-darwin-arm64.tar.gz"
      sha256 "c742e1a6d6b6ac2c351e145c953e5ffbdab656d1e622372c96f504d51e1b3bd1"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.2.0/exmd-darwin-amd64.tar.gz"
      sha256 "96b8cc9678f4806a9a4f656576a86ba17ca85dd66e7b969a6e89852f6b583502"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v2.2.0/exmd-linux-arm64.tar.gz"
      sha256 "863db90d41353a062303cadc29330c0d8d4063e4bfc9f7aa7245780f154e43f6"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v2.2.0/exmd-linux-amd64.tar.gz"
      sha256 "9107cda6b513f8c6d36b070ab87ff6c80cab547a19e3be7a1d436ff7f4a43b17"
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
