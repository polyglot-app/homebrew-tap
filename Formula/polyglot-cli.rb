class PolyglotCli < Formula
  desc "Localization compiler CLI for ICU MessageFormat v2 and Project Fluent"
  homepage "https://polyglotstudio.app/"
  version "0.6.0"
  license "AGPL-3.0-or-later"

  livecheck do
    url "https://github.com/polyglot-app/polyglot"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://downloads.polyglotstudio.app/v#{version}/polyglot-cli-#{version}-aarch64-apple-darwin-ce.tar.gz"
      sha256 "9113211b0bef7f8883d4e6979b9ddd3b66f5cc85640a219cd1a660e279c5628a"
    end
  end

  on_linux do
    on_intel do
      url "https://downloads.polyglotstudio.app/v#{version}/polyglot-#{version}-linux-x86_64-ce.tar.gz"
      sha256 "d6d70c4857295c42734f746e8e9f7aa4d2277bec27752964502d0735b82ac068"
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
