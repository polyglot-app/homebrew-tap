class PolyglotCli < Formula
  desc "Localization compiler CLI for ICU MessageFormat v2 and Project Fluent"
  homepage "https://polyglotstudio.app/"
  version "0.5.0"
  license "AGPL-3.0-or-later"

  livecheck do
    url "https://github.com/polyglot-app/polyglot"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://downloads.polyglotstudio.app/v#{version}/polyglot-cli-#{version}-aarch64-apple-darwin-ce.tar.gz"
      sha256 "ead81721710821dc2883ceaeb267754b85320d38f1db224ca6ad6151537ae869"
    end
  end

  on_linux do
    on_intel do
      url "https://downloads.polyglotstudio.app/v#{version}/polyglot-#{version}-linux-x86_64-ce.tar.gz"
      sha256 "dac66cab52c463d8facfae7c09897b63fd9382b434a375fa990965c0f770ff2b"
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
