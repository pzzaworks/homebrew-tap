class Trodden < Formula
  desc "Gives every coding agent session what earlier ones found out"
  homepage "https://trodden.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.7/trodden-aarch64-apple-darwin.gz"
      sha256 "fcf905fb18579d37dc7f640761cbb9f63b18e08a6d546e1593667517498f86bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.7/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "f369360c0a3ccf80b0f3344c6c927b1f9fe8d6632efd767875e98bd7bf6c04b3"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.7/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "9577b8bce77f9d2510b734b4f6115e9cbc07f089256d51840942456194084b3c"
    end
  end

  def install
    bin.install Dir["trodden-*"].first => "trodden"
  end

  def caveats
    <<~EOS
      Set it up for the coding agents on this machine, once:
        trodden init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trodden --version")
  end
end
