cask "refract-app" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0"
  sha256 arm:   "6b6b7b64ce184ce86afbbe6bf9bc7878a849677dc65f7956dad06735b1c0dc67",
         intel: "29335a90d319a3dd5ee4312311b77606d517471fedf41923a197ffeaea6d2f0b"

  url "https://github.com/Use-Refract/Refract/releases/download/v#{version}/Refract-#{arch}.dmg"
  name "Refract"
  desc "LaTeX workspace with an AI assistant"
  homepage "https://github.com/Use-Refract/Refract"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Refract.app"

  zap trash: [
    "~/Library/Caches/io.github.ponytojas.Refract",
    "~/Library/HTTPStorages/io.github.ponytojas.Refract",
    "~/Library/Logs/Refract",
    "~/Library/Preferences/io.github.ponytojas.Refract.plist",
    "~/Library/Saved Application State/io.github.ponytojas.Refract.savedState",
    "~/Library/WebKit/io.github.ponytojas.Refract",
  ]

  caveats <<~EOS
    Uninstalling, even with --zap, keeps your projects in
      ~/Library/Application Support/Refract
    and Refract's key in the Keychain (item "Refract"). Delete them yourself
    only if you no longer need those projects.
  EOS
end
