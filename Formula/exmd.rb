class Exmd < Formula
  desc "Run executable Markdown runbooks in your terminal"
  homepage "https://github.com/michaelishri/exmd"

  on_macos do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.13.0/exmd-darwin-arm64.tar.gz"
      sha256 "b17bf30287bd18900df23c5bc0507be7a0a05ac623eb89464583a34999c2d479"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.13.0/exmd-darwin-amd64.tar.gz"
      sha256 "5bbe4699b9ab83678030309d025c91bd711e4217fd2710879dd61776f39cb31d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/michaelishri/exmd/releases/download/v0.13.0/exmd-linux-arm64.tar.gz"
      sha256 "3df37a4c503fa96e71a1f6d0a845483638ac3652eee372eb24c44798fa54b4b2"
    end
    on_intel do
      url "https://github.com/michaelishri/exmd/releases/download/v0.13.0/exmd-linux-amd64.tar.gz"
      sha256 "135c6277a9139800a31fb204c7e2c32d726d25298fde2c60de3af8fd4cd6034a"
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
