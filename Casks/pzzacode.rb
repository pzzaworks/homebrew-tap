cask "pzzacode" do
  version "0.3.29"
  sha256 "8ca0946df743dd7efc2e89f106c3a29f68acc7d8986fafd282f00792bffed6f6"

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
