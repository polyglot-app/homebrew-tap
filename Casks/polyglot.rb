cask "polyglot" do
  version "0.6.0"
  sha256 "76e0eac4e8e3990f7ba3ec6f0b4d34308f97280e87b3c2b764039c3738dde585"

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
