# Generated with JReleaser 1.27.0 at 2026-12-24T03:28:49.194398676Z
cask "jcommander" do
  arch arm: "arm64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "798618f027889c3b3834fc34a98a1fcd245103019838d41ecb17b3623cf9da16",
         intel: "2534da72e61e5635d890a49a22ccf31183063a56e0b3ed21eaca7a385512f1b6"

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
