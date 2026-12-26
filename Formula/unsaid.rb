class Unsaid < Formula
  desc "Tells every coding agent session what you said in earlier ones"
  homepage "https://unsaid.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.0/unsaid-aarch64-apple-darwin.gz"
      sha256 "44cd527b0579f92ee2f89ecf6ea903778c4ab2baf59836ce2f69b89626aa889f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.0/unsaid-aarch64-unknown-linux-gnu.gz"
      sha256 "ad6b6fbe55e7cdf7ceeff43e93751adcecee32b4c3d708ff765f8c584d057855"
    end
    on_intel do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.0/unsaid-x86_64-unknown-linux-gnu.gz"
      sha256 "1dd8077c6be4a931eef31a94781251d709b2b8182b041f102bf6d993be2927d2"
    end
  end

  def install
    bin.install Dir["unsaid-*"].first => "unsaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unsaid --version")
  end
end
