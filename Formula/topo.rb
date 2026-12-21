# typed: false
# frozen_string_literal: true

# Template: the release workflow fills in 0.1.0-alpha.6, https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.6, Topo, Describe your software in plain text; get diagrams and documents and the __SHA_*__ values
# and commits the result to Formula/topo.rb in gautampachnanda101/homebrew-tap.
class Topo < Formula
  desc "Describe your software in plain text; get diagrams and documents"
  homepage "https://gautampachnanda101.github.io/topologue/"
  version "0.1.0-alpha.6"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.6/topo_Darwin_x86_64.tar.gz"
      sha256 "ec28578556533c4bf348e20126e591e9865d296fa7ee27a767ea56a84fc5352f"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.6/topo_Darwin_arm64.tar.gz"
      sha256 "5ede56244a9abbf37df5bb9bda4b2f74cee56af4d3d71b8bd3bef0bb2f62802c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.6/topo_Linux_x86_64.tar.gz"
      sha256 "a41019f68ac576febd25a13aeb294b90c03d78604e05c787c1496346c3607191"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.6/topo_Linux_arm64.tar.gz"
      sha256 "a898dd1c0df7d9b6eda9933f3e817afd3b28ab582f6487a72c99ebe76e10a0f4"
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
