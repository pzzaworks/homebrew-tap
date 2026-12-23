class Byheart < Formula
  desc "Tells code an agent looked up from code it wrote from memory"
  homepage "https://byheart.pzza.works"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.3.0/byheart-aarch64-apple-darwin.gz"
      sha256 "a63867d4e4f5dedcead4fc7ad3af540d5bbb2d76e0772ef56de838c3e2cac35f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.3.0/byheart-aarch64-unknown-linux-gnu.gz"
      sha256 "1a814e3a5de4c9341235a151d5e2c734eccf7bd01b8b06b61b907004f73226d0"
    end
    on_intel do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.3.0/byheart-x86_64-unknown-linux-gnu.gz"
      sha256 "0ebeab0417e00296a4b1ce9bb85fbea5843fc78caf64b27513ae5e08654c0078"
    end
  end

  def install
    bin.install Dir["byheart-*"].first => "byheart"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/byheart --version")
  end
end
