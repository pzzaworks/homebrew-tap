class Unsaid < Formula
  desc "Tells every coding agent session what you said in earlier ones"
  homepage "https://unsaid.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.1/unsaid-aarch64-apple-darwin.gz"
      sha256 "87c758a349db5535eea433c613f0ac8fd2dcbde9494e4537030e4414d3fa136d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.1/unsaid-aarch64-unknown-linux-gnu.gz"
      sha256 "f07da689af4859779cd9a6a3e71f2c44d18dce93923c007b1e7aef59502adc66"
    end
    on_intel do
      url "https://github.com/pzzaworks/unsaid/releases/download/v0.5.1/unsaid-x86_64-unknown-linux-gnu.gz"
      sha256 "26fa1f2793b885021761fe03ac6347489b8b4c582ce70083c43ca22b7e68cde6"
    end
  end

  def install
    bin.install Dir["unsaid-*"].first => "unsaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/unsaid --version")
  end
end
