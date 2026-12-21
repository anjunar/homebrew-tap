# Generated with JReleaser 1.27.0 at 2026-12-21T21:33:40.726406071Z
cask "jcommander" do
  arch arm: "arm64", intel: "x64"

  version "1.0.2"
  sha256 arm:   "1819ec9fbb65f4a26a57e9abd6172ef253f3e3d8898d064d5e99309a1a4673b7",
         intel: "c4c0fad9aee33f5cbb8652268e3512b95aea0559a0ba17625e1999275df98d6c"

  url "https://github.com/anjunar/jcommander/releases/download/v#{version}/JCommander-#{version}-#{arch}.dmg"
  name "JCommander"
  desc "Two-panel file manager"
  homepage "https://github.com/anjunar/jcommander"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "JCommander.app"

  zap trash: "~/Library/Application Support/JCommander"

  caveats <<~EOS
    JCommander is not notarized by Apple, so macOS blocks its first start. To allow it:
      xattr -dr com.apple.quarantine "#{appdir}/JCommander.app"
  EOS
end
