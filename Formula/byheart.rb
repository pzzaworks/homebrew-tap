class Byheart < Formula
  desc "Gives coding agents the API of the packages you have installed in one answer"
  homepage "https://byheart.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.3/byheart-aarch64-apple-darwin.gz"
      sha256 "6772b0361aa5028c98b42a15774609de5bc79844108f4355ac875d42b9239f41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.3/byheart-aarch64-unknown-linux-gnu.gz"
      sha256 "0393c70b33c52f6a383b447db1e4cf14ba03cb1656c8113ff5b3feda45f52c00"
    end
    on_intel do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.3/byheart-x86_64-unknown-linux-gnu.gz"
      sha256 "e9548f0b49af81c73f78d7b85dd016ea53abf079e063643f1f55c837a757503b"
    end
  end

  def install
    bin.install Dir["byheart-*"].first => "byheart"
  end

  def caveats
    <<~EOS
      Set it up for the coding agents on this machine, once:
        byheart init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/byheart --version")
  end
end
