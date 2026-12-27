class Unsaid < Formula
  desc "Tells every coding agent session what you said in earlier ones"
  homepage "https://unsaid.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.7/unsaid-aarch64-apple-darwin.gz"
      sha256 "ea66dc3de8346acf9edd834a235fe37461b2c3db7364031103bff9650ae3aaf6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.7/unsaid-aarch64-unknown-linux-gnu.gz"
      sha256 "7e2ec0966c30c825e1f73c32d4c4d9c82debbeac2576421cf34845185f1445c9"
    end
    on_intel do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.7/unsaid-x86_64-unknown-linux-gnu.gz"
      sha256 "e0a32020a6f98e18f12b6d98d688fdd814c9feaa9c1d22b03f16e89ee89b37ea"
    end
  end

  def install
    bin.install Dir["unsaid-*"].first => "unsaid"
  end

  def caveats
    <<~EOS
      Set it up for the coding agents on this machine, once:
        unsaid init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unsaid --version")
  end
end
