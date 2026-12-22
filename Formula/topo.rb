# typed: false
# frozen_string_literal: true

# Template: the release workflow fills in 0.1.0-alpha.11, https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.11, Topo, Describe your software in plain text; get diagrams and documents and the __SHA_*__ values
# and commits the result to Formula/topo.rb in gautampachnanda101/homebrew-tap.
class Topo < Formula
  desc "Describe your software in plain text; get diagrams and documents"
  homepage "https://gautampachnanda101.github.io/topologue/"
  version "0.1.0-alpha.11"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.11/topo_Darwin_x86_64.tar.gz"
      sha256 "da5dd94432a5918a77bae0295b14deb888436d9b6d42ddea68807b6d35e06930"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.11/topo_Darwin_arm64.tar.gz"
      sha256 "d92985733f2fc01a468b90347b65bcae25d888b68b9106fd462943290242f770"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.11/topo_Linux_x86_64.tar.gz"
      sha256 "9f9ca93eb846baeac6b4607ed2012654b4e6ed8214e28e5778a7a99561ab703d"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.11/topo_Linux_arm64.tar.gz"
      sha256 "fd0d3d2fbb0c091f6d1c052a6f0530ea9fb4fbcabb6150a7662b34aec6b8523c"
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
