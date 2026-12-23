class Trodden < Formula
  desc "Finds the files coding agents wrongly expect in a codebase"
  homepage "https://trodden.pzza.works"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.3.0/trodden-aarch64-apple-darwin.gz"
      sha256 "b57b4ae7a28ba0fcdab6c1ae3bc88e3ccd365d4e9c92b283074ffeb5fd74e386"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.3.0/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "757d5769b023241e89b7f0308e14e08c3ffbba11f9b31bb3b4b5e91837626f12"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.3.0/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "8fb9c9e91bb398d7d5d912c8d70c5b502e95762d1aa1929e9d79717c3c4f4ad9"
    end
  end

  def install
    bin.install Dir["trodden-*"].first => "trodden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trodden --version")
  end
end
