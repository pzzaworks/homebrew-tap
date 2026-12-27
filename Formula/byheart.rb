class Byheart < Formula
  desc "Gives coding agents the API of the packages you have installed in one answer"
  homepage "https://byheart.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.2/byheart-aarch64-apple-darwin.gz"
      sha256 "8ced88572feaf2ef3f49fd9422237765aab96034b4bcc770742e20f6ad74536a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.2/byheart-aarch64-unknown-linux-gnu.gz"
      sha256 "b82c33dc84da19183dc65f716c2cc4562b46a785ab9114e4ac46f38ed976a252"
    end
    on_intel do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.2/byheart-x86_64-unknown-linux-gnu.gz"
      sha256 "f5cf509402b5323a62160ec1ea55af52f52c81c1ea60e53fe0040f065ba548b4"
    end
  end

  def install
    bin.install Dir["byheart-*"].first => "byheart"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/byheart --version")
  end
end
