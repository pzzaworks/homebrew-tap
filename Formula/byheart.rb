class Byheart < Formula
  desc "Tells code an agent looked up from code it wrote from memory"
  homepage "https://byheart.pzza.works"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.4.0/byheart-aarch64-apple-darwin.gz"
      sha256 "8abd2d02e0f7d19db0696def6e8355a659ad17ecc5123b345274e160f4660e4b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.4.0/byheart-aarch64-unknown-linux-gnu.gz"
      sha256 "f006a88ec264b1d9eb660bab950422b79544544e3fc59e56038b86585e035810"
    end
    on_intel do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.4.0/byheart-x86_64-unknown-linux-gnu.gz"
      sha256 "25e05c5380b736b26e0669dfb43ffde4984babfdf85aff83f96d5416a754bf81"
    end
  end

  def install
    bin.install Dir["byheart-*"].first => "byheart"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/byheart --version")
  end
end
