class Byheart < Formula
  desc "Gives coding agents the API of the packages you have installed in one answer"
  homepage "https://byheart.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.1/byheart-aarch64-apple-darwin.gz"
      sha256 "7643ac9886a0e8f940516c39b68a79c15c4a866ec46a1ab8b7255326c6f016f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.1/byheart-aarch64-unknown-linux-gnu.gz"
      sha256 "e4197f19398baf67044fc98231750f3717ea28a62b18c19c496903de1f70df52"
    end
    on_intel do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.1/byheart-x86_64-unknown-linux-gnu.gz"
      sha256 "192ae12badb82584bd26847856a4e4e9c5e04f866fcb7b8ec8d5e2411426f93f"
    end
  end

  def install
    bin.install Dir["byheart-*"].first => "byheart"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/byheart --version")
  end
end
