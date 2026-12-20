cask "polyglot" do
  version "0.7.1"
  sha256 "b85eff7011fd7caf17abdea9efb4e5e04dc14ca6e7662731f64d3423ae34417c"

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
