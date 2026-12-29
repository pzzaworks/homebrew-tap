cask "pzzacode" do
  version "0.3.27"
  sha256 "f8118041a0817452c0553f43a2978950a5aa0291d3bdc0624f17b642e453e225"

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
