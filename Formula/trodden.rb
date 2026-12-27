class Trodden < Formula
  desc "Gives every coding agent session what earlier ones found out"
  homepage "https://trodden.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.2/trodden-aarch64-apple-darwin.gz"
      sha256 "0740011f2d0acbf8866af73a3f43e2863eef4ef468803f6ceb977822e37a11b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.2/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "dcc9506708e532cd1c456a5334ed5045dac2480eac4d8486f2041600f6ed3869"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.2/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "d625a6131471b18f9ee63717fcac197c4773b42cb8e39683c918bd7850f56e1c"
    end
  end

  def install
    bin.install Dir["trodden-*"].first => "trodden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trodden --version")
  end
end
