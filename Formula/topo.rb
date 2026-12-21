# typed: false
# frozen_string_literal: true

# Template: the release workflow fills in 0.1.0-alpha.7, https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.7, Topo, Describe your software in plain text; get diagrams and documents and the __SHA_*__ values
# and commits the result to Formula/topo.rb in gautampachnanda101/homebrew-tap.
class Topo < Formula
  desc "Describe your software in plain text; get diagrams and documents"
  homepage "https://gautampachnanda101.github.io/topologue/"
  version "0.1.0-alpha.7"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.7/topo_Darwin_x86_64.tar.gz"
      sha256 "0dd662522ce0be45338007240116f0924c3887f3e6f89e3c4f09a272e6be0926"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.7/topo_Darwin_arm64.tar.gz"
      sha256 "17ee56348c317a4c5a9a11248b972a60f63b1ca5ad2c9cd64062c94d3cdb5a01"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.7/topo_Linux_x86_64.tar.gz"
      sha256 "61930e31e48e0b2fec13ba635e0bccfed5f95450b9358524aa6fe35b323cfb81"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.7/topo_Linux_arm64.tar.gz"
      sha256 "9d4a0a4a60453e7a573cf974fff27c014be2cafde387f28d3dc0eb021d3c8dc5"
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
