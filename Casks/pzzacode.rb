cask "pzzacode" do
  version "0.3.37"
  sha256 "14f0df8f5e989e59f39b8fa2f06944767fe0ff2e46a8a4f6e87f717351021f68"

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
