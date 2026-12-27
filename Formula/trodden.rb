class Trodden < Formula
  desc "Gives every coding agent session what earlier ones found out"
  homepage "https://trodden.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.4/trodden-aarch64-apple-darwin.gz"
      sha256 "cdf220cbc2ad7dddd348b81ae7beae163206de0b3d25e7bf3e7e12a347499838"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.4/trodden-aarch64-unknown-linux-gnu.gz"
      sha256 "5fc48b1029fbeaa3d035aa549982daaeb960220bbcadcf2d0461acc37efb51c4"
    end
    on_intel do
      url "https://github.com/pzzaworks/trodden/releases/download/v0.5.4/trodden-x86_64-unknown-linux-gnu.gz"
      sha256 "2d5afbe831fe898121a2e9713103697f59e60d4d8c344493ea85c03386b66cdf"
    end
  end

  def install
    bin.install Dir["trodden-*"].first => "trodden"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/trodden --version")
  end
end
