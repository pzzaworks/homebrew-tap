class Unsaid < Formula
  desc "Tells every coding agent session what you said in earlier ones"
  homepage "https://unsaid.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.4/unsaid-aarch64-apple-darwin.gz"
      sha256 "5892cb0ca9c83b91e391579e6dc428c5132051000ba7addcbc886b88c408858d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.4/unsaid-aarch64-unknown-linux-gnu.gz"
      sha256 "29d0dc03c7ad62eb9c33a972b0ea6e8ce32ab9178e5058a5a6b7fed8feca0f75"
    end
    on_intel do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.4/unsaid-x86_64-unknown-linux-gnu.gz"
      sha256 "07b62ce9185ffd773a2c3b7f31710d5aa68d9f438bb2cc9dea5a117730e5b1af"
    end
  end

  def install
    bin.install Dir["unsaid-*"].first => "unsaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unsaid --version")
  end
end
