class Trodden < Formula
  desc "Gives every coding agent session what earlier ones found out"
  homepage "https://trodden.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.3/trodden-aarch64-apple-darwin.gz"
      sha256 "cc31834f1141776fd2fc94cbf2a3e713ef97244b4c6e65e88ea41aec52f4f24f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.3/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "cb43b0eb243926470218e06ebc9ab5e9421e1ce8b1c162424a2021b5a81f5331"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.3/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "8bbcb5cf24e43e68c4b08ca05ebcea81024c3dd254ada615adf587ae05e2e6b4"
    end
  end

  def install
    bin.install Dir["trodden-*"].first => "trodden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trodden --version")
  end
end
