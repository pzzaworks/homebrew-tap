class Byheart < Formula
  desc "Gives coding agents the API of the packages you have installed in one answer"
  homepage "https://byheart.pzza.works"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.0/byheart-aarch64-apple-darwin.gz"
      sha256 "85a6565b6fba8f9e3971ed647e2760310edc082a877dea5654f2810fb3f8adb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.0/byheart-aarch64-unknown-linux-gnu.gz"
      sha256 "5caca76eb1b280e756637ae7772046cb01dbe0eabccdb4fe6234e0f1cfc1ac67"
    end
    on_intel do
      url "https://github.com/pzzaworks/byheart/releases/download/v0.5.0/byheart-x86_64-unknown-linux-gnu.gz"
      sha256 "84c66d281510cbf2617cede1acdc4691820a9e8925184cf56d25ed807144c2a1"
    end
  end

  def install
    bin.install Dir["byheart-*"].first => "byheart"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/byheart --version")
  end
end
