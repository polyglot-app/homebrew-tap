cask "polyglot" do
  version "0.5.0"
  sha256 "d96c2bdab68df58a39379a9f337f878994834a0741d112b673d213e85b69e5c7"

  url "https://downloads.polyglotstudio.app/v#{version}/Polyglot-#{version}-aarch64-apple-darwin-ce.dmg"
  name "Polyglot"
  desc "AI-assisted localization studio for ICU MessageFormat v2 and Fluent"
  homepage "https://polyglotstudio.app/"

  livecheck do
    url "https://github.com/polyglot-app/polyglot"
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Polyglot.app"

  zap trash: [
    "~/Library/Application Support/app.polyglot",
    "~/Library/Caches/app.polyglot",
    "~/Library/Preferences/app.polyglot.plist",
    "~/Library/Saved Application State/app.polyglot.savedState",
  ]
end
