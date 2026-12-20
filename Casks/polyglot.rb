cask "polyglot" do
  version "0.7.0"
  sha256 "63972862d755ef4b7aa53644657f6a3ce04508cd7eaf12d3ee6b62c09a127e06"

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
