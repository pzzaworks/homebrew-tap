class Unsaid < Formula
  desc "Shows what a coding agent decided for you"
  homepage "https://unsaid.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.4.1/unsaid-aarch64-apple-darwin.gz"
      sha256 "dce247b2d8febd52219fc10594fe4789b97061d9d4374256ba634951452252c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.4.1/unsaid-aarch64-unknown-linux-gnu.gz"
      sha256 "8a1c30818f15866b65143b354c0401c773c214eb924bf60202fa088f7b09174e"
    end
    on_intel do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.4.1/unsaid-x86_64-unknown-linux-gnu.gz"
      sha256 "477357ae33d0fa8cb580fecfc51e23d5387a546c8bc5189107819b8af8a31612"
    end
  end

  def install
    bin.install Dir["unsaid-*"].first => "unsaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unsaid --version")
  end
end
