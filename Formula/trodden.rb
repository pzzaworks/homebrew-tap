class Trodden < Formula
  desc "Gives every coding agent session what earlier ones found out"
  homepage "https://trodden.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.1/trodden-aarch64-apple-darwin.gz"
      sha256 "ad130b056c5b9a890bc5575153c1a3af5b10ef11d5fdd89db86d688a40508e88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.1/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "6e2d4de5a1ee5d6445f08dced79f433c710d2544ae4e6da25d3e04e8ac961a0a"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.1/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "a2dabd76138064f24102a1bee918abac862538748bf95199102ab86ee5161061"
    end
  end

  def install
    bin.install Dir["trodden-*"].first => "trodden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trodden --version")
  end
end
