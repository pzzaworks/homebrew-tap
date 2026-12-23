class Unsaid < Formula
  desc "Shows what a coding agent decided for you"
  homepage "https://unsaid.pzza.works"
  version "0.3.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.3.1/unsaid-aarch64-apple-darwin.gz"
      sha256 "ed3a9b68233663a334f1cdc60bfacbf38bb8d97427829be9bcce627e986d2e64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.3.1/unsaid-aarch64-unknown-linux-gnu.gz"
      sha256 "6ca036cb3af76c9f1075bb3ad34916f6785cc38a2b7ef9e1610c697233b75547"
    end
    on_intel do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.3.1/unsaid-x86_64-unknown-linux-gnu.gz"
      sha256 "c5b7aaab2c786ebbbf3c98ed7fca083ec4dd34c7312b2f2d98d0e7042dc02c17"
    end
  end

  def install
    bin.install Dir["unsaid-*"].first => "unsaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unsaid --version")
  end
end
