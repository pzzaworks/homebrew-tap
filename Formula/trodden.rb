class Trodden < Formula
  desc "Gives every coding agent session what earlier ones found out"
  homepage "https://trodden.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.6/trodden-aarch64-apple-darwin.gz"
      sha256 "61ae26067161d92ce570ccb8f1950d888d6d09d74c21413f87069c42d2b55b22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.6/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "50e75343e0de4700c79da4ab1c69d7e0d7578a4e327d95d458f33a6dddd67bad"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.6/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "76ecb3d3e4c6cac8a3f15d29217cbeaa80d6bd5245dea00921092a83955f915a"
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
