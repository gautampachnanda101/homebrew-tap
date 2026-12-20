# typed: false
# frozen_string_literal: true

# Template: the release workflow fills in 0.1.0-alpha.2, https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.2, TopoAlpha, Pre-release of topo: describe your software in plain text; get diagrams and documents, topo and the __SHA_*__ values
# and commits the result to Formula/topo.rb (Formula/topo-alpha.rb for a pre-release) in gautampachnanda101/homebrew-tap.
class TopoAlpha < Formula
  desc "Pre-release of topo: describe your software in plain text; get diagrams and documents"
  homepage "https://gautampachnanda101.github.io/topologue/"
  version "0.1.0-alpha.2"
  license "BUSL-1.1"

  conflicts_with "topo", because: "both install a program called topo"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.2/topo_Darwin_x86_64.tar.gz"
      sha256 ""
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.2/topo_Darwin_arm64.tar.gz"
      sha256 ""
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.2/topo_Linux_x86_64.tar.gz"
      sha256 ""
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.2/topo_Linux_arm64.tar.gz"
      sha256 ""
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
