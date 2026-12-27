class Unsaid < Formula
  desc "Tells every coding agent session what you said in earlier ones"
  homepage "https://unsaid.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.2/unsaid-aarch64-apple-darwin.gz"
      sha256 "f2adc74395acae331bc966d7c32594770c5a48e4447586f82c24480ed4b70c6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.2/unsaid-aarch64-unknown-linux-gnu.gz"
      sha256 "b586e043fd30e9fbc70cc968e3417ee8cc63d5ba06220a52f550614ee5f24fd1"
    end
    on_intel do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.2/unsaid-x86_64-unknown-linux-gnu.gz"
      sha256 "f71514189f38abd39d89d20f0a43188ede04f3b858f75e4d714b82ec24d5af46"
    end
  end

  def install
    bin.install Dir["unsaid-*"].first => "unsaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unsaid --version")
  end
end
