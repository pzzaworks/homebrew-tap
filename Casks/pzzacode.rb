cask "pzzacode" do
  version "0.3.43"
  sha256 "fa8c66ce171cec53c0360d25d2f22c384f41a26c0e0291c2acbc08464076c602"

  url "https://github.com/pzzaworks/pzza-code/releases/download/v#{version}/PzzaCode_#{version}_aarch64.dmg"
  name "PzzaCode"
  desc "Runs coding agents side by side in one grid of terminals"
  homepage "https://code.pzza.works/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "PzzaCode.app"
end
