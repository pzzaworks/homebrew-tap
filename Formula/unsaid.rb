class Unsaid < Formula
  desc "Tells every coding agent session what you said in earlier ones"
  homepage "https://unsaid.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.5/unsaid-aarch64-apple-darwin.gz"
      sha256 "500d18f9778e278e259a51c1ed41a5410731e9fc2ec834a0d2a7464ab4fd88c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.5/unsaid-aarch64-unknown-linux-gnu.gz"
      sha256 "e0f0365a93c7b6a2cc2a31ed4c7bece65134296c95d3ac0032c5eec1e5ebcfc5"
    end
    on_intel do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.5/unsaid-x86_64-unknown-linux-gnu.gz"
      sha256 "c87f37bd29cfbc2f5da07a885568aeb913181b99a14ba80f2329a209b93af732"
    end
  end

  def install
    bin.install Dir["unsaid-*"].first => "unsaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unsaid --version")
  end
end
