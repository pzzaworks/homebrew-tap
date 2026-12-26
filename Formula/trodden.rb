class Trodden < Formula
  desc "Finds the files coding agents wrongly expect in a codebase"
  homepage "https://trodden.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.4.1/trodden-aarch64-apple-darwin.gz"
      sha256 "d32b9df5c252c8f1e86264229779f3cfd132753581f7ee00f900b40e128bfb3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.4.1/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "16ddf2b9db45191ee6b520c3bb9d2d2c422b2483592595cf1ca35df8a1b5bfe5"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.4.1/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "547ecaae21347f8e917eebc908866c56dcaf811cce08c185e3708fb6c80e58d7"
    end
  end

  def install
    bin.install Dir["trodden-*"].first => "trodden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trodden --version")
  end
end
