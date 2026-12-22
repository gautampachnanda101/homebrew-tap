# typed: false
# frozen_string_literal: true

# Template: the release workflow fills in 0.1.0-alpha.10, https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.10, Topo, Describe your software in plain text; get diagrams and documents and the __SHA_*__ values
# and commits the result to Formula/topo.rb in gautampachnanda101/homebrew-tap.
class Topo < Formula
  desc "Describe your software in plain text; get diagrams and documents"
  homepage "https://gautampachnanda101.github.io/topologue/"
  version "0.1.0-alpha.10"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.10/topo_Darwin_x86_64.tar.gz"
      sha256 "1462eea60c4ca01e4518124e74250078099e565cb4576b2d5147a5f46849106c"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.10/topo_Darwin_arm64.tar.gz"
      sha256 "45e850cd2c313408be5611cc4d39fccabc6dae90db735dbc1d1d0cef2a073745"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.10/topo_Linux_x86_64.tar.gz"
      sha256 "fafcfe761a2623fb5a6c4dcd771c5a4ef02a37103044884c08940213fdf1807b"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.10/topo_Linux_arm64.tar.gz"
      sha256 "fa7ebf669463193ed98bc28db435eefcad8f0b73932973703e2babd8ba57013c"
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
