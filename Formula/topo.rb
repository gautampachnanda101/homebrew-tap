# typed: false
# frozen_string_literal: true

# Template: the release workflow fills in 0.1.0-alpha.5, https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.5, Topo, Describe your software in plain text; get diagrams and documents and the __SHA_*__ values
# and commits the result to Formula/topo.rb in gautampachnanda101/homebrew-tap.
class Topo < Formula
  desc "Describe your software in plain text; get diagrams and documents"
  homepage "https://gautampachnanda101.github.io/topologue/"
  version "0.1.0-alpha.5"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.5/topo_Darwin_x86_64.tar.gz"
      sha256 "9878e604ecfbad4ff1a09c6f697d57fc05e38e20666c2a79439564e4736d22a6"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.5/topo_Darwin_arm64.tar.gz"
      sha256 "e1ddac5aa9d2c70ab229f7828a285e0ec9b56cb919d3060941b110882ee1fda0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.5/topo_Linux_x86_64.tar.gz"
      sha256 "eac6015cef21761c0baf7d3f5b63c5b824fbdd32c3252818ab8aa33bbbd4f93a"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.5/topo_Linux_arm64.tar.gz"
      sha256 "1318e25f5b856777c1086182c77f3b45f3e86018677324fbe5208b299bc3aa93"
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
