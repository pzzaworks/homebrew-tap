class Byheart < Formula
  desc "Tells code an agent looked up from code it wrote from memory"
  homepage "https://byheart.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.4.1/byheart-aarch64-apple-darwin.gz"
      sha256 "50485a7e2b3be3633670876bb5c4d52fa205559be66b7e8a1d101b9ae15a9a58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.4.1/byheart-aarch64-unknown-linux-gnu.gz"
      sha256 "edbfa068c5bc03bd2255d6480016d498581289815a0a2a5cfc86b4d57c7d5429"
    end
    on_intel do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.4.1/byheart-x86_64-unknown-linux-gnu.gz"
      sha256 "d51bb62eedf3dacdeb03bfd380101dae068184189aa4599ff0a2b29e33993431"
    end
  end

  def install
    bin.install Dir["byheart-*"].first => "byheart"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/byheart --version")
  end
end
