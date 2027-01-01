cask "pzzacode" do
  version "0.3.41"
  sha256 "885551e6491531f0674970772e1daf3fa01df1c3c88e70eab9a9df09929a0da3"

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
