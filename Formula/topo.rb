# typed: false
# frozen_string_literal: true

# Template: the release workflow fills in 0.1.0-alpha.13, https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.13, Topo, Describe your software in plain text; get diagrams and documents and the __SHA_*__ values
# and commits the result to Formula/topo.rb in gautampachnanda101/homebrew-tap.
class Topo < Formula
  desc "Describe your software in plain text; get diagrams and documents"
  homepage "https://gautampachnanda101.github.io/topologue/"
  version "0.1.0-alpha.13"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.13/topo_Darwin_x86_64.tar.gz"
      sha256 "0328c51ab1ef915613d0f24c634426efe666c64a2635752d2bfc2e9d2df68dd1"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.13/topo_Darwin_arm64.tar.gz"
      sha256 "7ad9f5f56f26fb0e59eebf263cdd1d5a4c75f4790d3b722bcd275ab6eaf10618"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.13/topo_Linux_x86_64.tar.gz"
      sha256 "811405e8aafcd02e9698aced2eeb9d87aeea2e0724dcefb1c009187764fbc52f"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.13/topo_Linux_arm64.tar.gz"
      sha256 "110e9c6bb9f10373f0a23dc76e1e20636515dc34753d4912300a7acdc6cafb03"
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
