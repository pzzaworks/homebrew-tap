class Unsaid < Formula
  desc "Tells every coding agent session what you said in earlier ones"
  homepage "https://unsaid.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.3/unsaid-aarch64-apple-darwin.gz"
      sha256 "73f2ecd1b669b27180fbe30fab43ecf6e4ab8e424609a817696282275e324cdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.3/unsaid-aarch64-unknown-linux-gnu.gz"
      sha256 "d187fed3f1b3c1c4718714156486e9b05b22668ac4e4f1013d8f74298e5bf903"
    end
    on_intel do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.3/unsaid-x86_64-unknown-linux-gnu.gz"
      sha256 "f796eb7bf3b462d55e37190b92ba3e7fb2c705ab3058ca8362ea17210b2b62ac"
    end
  end

  def install
    bin.install Dir["unsaid-*"].first => "unsaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unsaid --version")
  end
end
