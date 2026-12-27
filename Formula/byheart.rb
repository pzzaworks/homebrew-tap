class Byheart < Formula
  desc "Gives coding agents the API of the packages you have installed in one answer"
  homepage "https://byheart.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.4/byheart-aarch64-apple-darwin.gz"
      sha256 "9ce00c3f56737a144cb9cd18efa44da0d25aa6bd7985264af9d79973092196de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.4/byheart-aarch64-unknown-linux-gnu.gz"
      sha256 "5fd464f9454db7f359df5c91f00db00023ed0a20de6e089fd5feeba8e16fca5d"
    end
    on_intel do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.4/byheart-x86_64-unknown-linux-gnu.gz"
      sha256 "ca1aedfa4eebdb149221889d5a488f605c891410d1ffccd0eddb2eb5c916bd30"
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
