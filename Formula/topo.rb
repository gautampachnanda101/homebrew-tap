# typed: false
# frozen_string_literal: true

# Template: the release workflow fills in 0.1.0-alpha.4, https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.4, Topo, Describe your software in plain text; get diagrams and documents and the __SHA_*__ values
# and commits the result to Formula/topo.rb in gautampachnanda101/homebrew-tap.
class Topo < Formula
  desc "Describe your software in plain text; get diagrams and documents"
  homepage "https://gautampachnanda101.github.io/topologue/"
  version "0.1.0-alpha.4"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.4/topo_Darwin_x86_64.tar.gz"
      sha256 "95aa3bb70f5c58d49727117986288ae8599cb253626e2b7e9db2d989f844b15c"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.4/topo_Darwin_arm64.tar.gz"
      sha256 "c57960fb45f28701b2ac62759f71661c93f12c93e3f5cbc1cc02ccdc20f6ce8f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.4/topo_Linux_x86_64.tar.gz"
      sha256 "17780c4684632631fd0dec39fb83632e0a5a9ea93abca6ea08eeaaeca3149835"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.4/topo_Linux_arm64.tar.gz"
      sha256 "e0a5fc7fb87393eb47e464b6667156537a4b8cca5b254814f92663ab6504f7d5"
    end
  end

  def install
    bin.install "topo"
  end

  def caveats
    <<~EOS
      Start here:
        topo help
        topo examples --out playground && topo serve playground

      Your settings, a copy of the examples and your workspaces live in ~/.topo:
        topo home --init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/topo --version")
    assert_match "Usage: topo", shell_output("#{bin}/topo --help")
  end
end
