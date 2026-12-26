class Unsaid < Formula
  desc "Shows what a coding agent decided for you"
  homepage "https://unsaid.pzza.works"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.4.0/unsaid-aarch64-apple-darwin.gz"
      sha256 "2746cb62bc174900a33e5dc1c74675aeed6275419ff7b9f0f8b280b6786261d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.4.0/unsaid-aarch64-unknown-linux-gnu.gz"
      sha256 "7179c38f051673895845a204d2ea3bddd72aa3f1129b3c5ec36b66d716b48bfb"
    end
    on_intel do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.4.0/unsaid-x86_64-unknown-linux-gnu.gz"
      sha256 "81479d34b8a3d126eabfb7a27e0a1fed34af551225d7d945e11eb597c27501be"
    end
  end

  def install
    bin.install Dir["unsaid-*"].first => "unsaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unsaid --version")
  end
end
