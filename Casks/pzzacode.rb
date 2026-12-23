cask "pzzacode" do
  version "0.3.18"
  sha256 "11adee468bc3a77ef567fb60673e7f13b41bab8e50dbc09aabfe36d864676035"

  url "https://github.com/pzzaworks/pzza-code/releases/download/v#{version}/PzzaCode_#{version}_aarch64.dmg",
      verified: "github.com/pzzaworks/pzza-code/"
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
