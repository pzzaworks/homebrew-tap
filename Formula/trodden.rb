class Trodden < Formula
  desc "Finds the files coding agents wrongly expect in a codebase"
  homepage "https://trodden.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.4.2/trodden-aarch64-apple-darwin.gz"
      sha256 "6dcbf28ebf8f851ea284f72ed92ecc40517da1e98d02c97c3a0e24bf57dfe904"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.4.2/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "d0213f2ea3705a46f9e960e7c9b352036909d983793e2a6bfc392cc6a17c6046"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.4.2/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "96d68d9a76e082ad0cca54af23acc00841c989c878e5822f20483ea4fb06d099"
    end
  end

  def install
    bin.install Dir["trodden-*"].first => "trodden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trodden --version")
  end
end
