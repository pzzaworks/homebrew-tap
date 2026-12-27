class Trodden < Formula
  desc "Gives every coding agent session what earlier ones found out"
  homepage "https://trodden.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.5/trodden-aarch64-apple-darwin.gz"
      sha256 "87a609b05652f077b04421ae3fa707280e9db866156c1a4cca42768446041a06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.5/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "c088131b94cc52e39f6fa7706da5a7a806a4b008c547d50356fd7f11f7a8c66b"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.5/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "0b2187dfd2d582d703b8ff35d5e01c731e56f3da6924814a4fe5e90a9b1d7558"
    end
  end

  def install
    bin.install Dir["trodden-*"].first => "trodden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trodden --version")
  end
end
