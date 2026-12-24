cask "polyglot" do
  version "0.9.3"
  sha256 "74d75b12dc686696e1412c57fae9b66d2f7df4dc06db8418c0dc41002cb3d113"

  url "https://downloads.polyglotstudio.app/v#{version}/Polyglot-#{version}-aarch64-apple-darwin-pro.dmg"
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
