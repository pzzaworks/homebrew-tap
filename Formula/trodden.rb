class Trodden < Formula
  desc "Gives every coding agent session what earlier ones found out"
  homepage "https://trodden.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.0/trodden-aarch64-apple-darwin.gz"
      sha256 "66cc96535defdb6db6b2407fe91fd80a5bb7df220a9639dd1c236fcf5211e0ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.0/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "f592c6fb9da6fa6251e6b18d96b3f4985d50c6c50b31be90fad41302df2fd216"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.0/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "5e6f2bbed2581309416e4e95f7add9c704a33ab848ecf639c6e96c9aed4216e5"
    end
  end

  def install
    bin.install Dir["trodden-*"].first => "trodden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trodden --version")
  end
end
