class Trodden < Formula
  desc "Finds the files coding agents wrongly expect in a codebase"
  homepage "https://trodden.pzza.works"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.4.0/trodden-aarch64-apple-darwin.gz"
      sha256 "f2eb2a3d7995184d9e7b538281b73fd7d8956623b0627532a4b8c03e7741409a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.4.0/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "0b890f9fe067f7847b79cf4e2f90a630f8188a0896911be506c37110a28bc846"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.4.0/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "c615eaa07d736b60833a6573f0d284cbd2dc05ec7b0934cf1beecaf8b9de335d"
    end
  end

  def install
    bin.install Dir["trodden-*"].first => "trodden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trodden --version")
  end
end
