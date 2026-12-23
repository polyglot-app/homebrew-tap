class PolyglotCli < Formula
  desc "Localization compiler CLI for ICU MessageFormat v2 and Project Fluent"
  homepage "https://polyglotstudio.app/"
  version "0.9.1"
  license "AGPL-3.0-or-later"

  livecheck do
    url "https://github.com/polyglot-app/polyglot"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://downloads.polyglotstudio.app/v#{version}/polyglot-cli-#{version}-aarch64-apple-darwin-ce.tar.gz"
      sha256 "9ce47a1953b7158abf84227a7ac3f128c14185005fc36180d56adc1a102b800d"
    end
  end

  on_linux do
    on_intel do
      url "https://downloads.polyglotstudio.app/v#{version}/polyglot-#{version}-linux-x86_64-ce.tar.gz"
      sha256 "49df68127d2078090f8217521b6f485809dfdfef1058b4c46d8a91a76dfbb72a"
    end
  end

  conflicts_with "polyglot", because: "both install a `polyglot` binary"

  def install
    bin.install "polyglot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/polyglot --version")
  end
end
