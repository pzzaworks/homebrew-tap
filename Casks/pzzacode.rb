cask "pzzacode" do
  version "0.3.30"
  sha256 "7c68b3fa977f1acd682c5f3f4aa019a9cb6d16dc1ebd8ac8fb3ae864525d2340"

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
