class PolyglotCli < Formula
  desc "Localization compiler CLI for ICU MessageFormat v2 and Project Fluent"
  homepage "https://polyglotstudio.app/"
  version "0.9.0"
  license "AGPL-3.0-or-later"

  livecheck do
    url "https://github.com/polyglot-app/polyglot"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://downloads.polyglotstudio.app/v#{version}/polyglot-cli-#{version}-aarch64-apple-darwin-ce.tar.gz"
      sha256 "4932adeb952b104c976baa33a53a7fd8220071e2fdef387888296b9eb63287c5"
    end
  end

  on_linux do
    on_intel do
      url "https://downloads.polyglotstudio.app/v#{version}/polyglot-#{version}-linux-x86_64-ce.tar.gz"
      sha256 "e44648689fda28bfbd38ef80c3fbbb5444fce52b58ec7848e25c12afd617de84"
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
