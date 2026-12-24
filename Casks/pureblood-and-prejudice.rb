cask "pureblood-and-prejudice" do
  arch arm: "arm64", intel: "x64"

  version "0.3.4"
  sha256 arm:   "7805e961a22593a01a7c990aa82c406afc74e6a1ac2f3fd4c9db41f09c908a14",
         intel: "21a7f2433d2d8932eddf7db5448b92f579428ca168f1bdd02602f81fa93f0408"

  url "https://github.com/CocolemonTV/pureblood-and-prejudice-releases/releases/download/v#{version}/Pureblood-and-Prejudice-#{version}-mac-#{arch}.dmg"
  name "Pureblood & Prejudice"
  desc "Unofficial fan visual novel set in a dark-academia wizarding school"
  homepage "https://github.com/CocolemonTV/pureblood-and-prejudice-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "pureblood-and-prejudice.app", target: "Pureblood & Prejudice.app"

  zap trash: [
    "~/Library/Application Support/Pureblood-and-Prejudice",
    "~/Library/Preferences/dev.ruizukun.purebloodandprejudice.plist",
    "~/Library/Saved Application State/dev.ruizukun.purebloodandprejudice.savedState",
  ]

  caveats <<~EOS
    This app is not signed by Apple. On first launch macOS may say it
    "can't be opened". Right-click the app in Applications and choose Open,
    or allow it under System Settings > Privacy & Security.

    `brew uninstall --zap` also deletes your save files.
  EOS
end
