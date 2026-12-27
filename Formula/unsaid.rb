class Unsaid < Formula
  desc "Tells every coding agent session what you said in earlier ones"
  homepage "https://unsaid.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.6/unsaid-aarch64-apple-darwin.gz"
      sha256 "fe267ee234804f22b10223c0ef69381818cae4ff83da82d47a024990ed4b4a05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.6/unsaid-aarch64-unknown-linux-gnu.gz"
      sha256 "97c1492c08e84885f0f5d7bc20c4cf2e5944b5ce409a9bb0fd50776c916f00ff"
    end
    on_intel do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.6/unsaid-x86_64-unknown-linux-gnu.gz"
      sha256 "41da66bdcd0a468c6e4160f5064a5083bab2bdcbb5ad953512f4a5d0658767ed"
    end
  end

  def install
    bin.install Dir["unsaid-*"].first => "unsaid"
  end

  def caveats
    <<~EOS
      Set it up for the coding agents on this machine, once:
        unsaid init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unsaid --version")
  end
end
