class PolyglotCli < Formula
  desc "Localization compiler CLI for ICU MessageFormat v2 and Project Fluent"
  homepage "https://polyglotstudio.app/"
  version "0.7.0"
  license "AGPL-3.0-or-later"

  livecheck do
    url "https://github.com/polyglot-app/polyglot"
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://downloads.polyglotstudio.app/v#{version}/polyglot-cli-#{version}-aarch64-apple-darwin-ce.tar.gz"
      sha256 "e7031dc3525e77291dbcfc37211a1c8b8e1368c082f68c1d74e68692de16cebd"
    end
  end

  on_linux do
    on_intel do
      url "https://downloads.polyglotstudio.app/v#{version}/polyglot-#{version}-linux-x86_64-ce.tar.gz"
      sha256 "29264240e6a45596f711d90ba75ad0670852b704ff7e055e555de45d7d5b5c25"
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
