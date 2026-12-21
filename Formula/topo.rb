# typed: false
# frozen_string_literal: true

# Template: the release workflow fills in 0.1.0-alpha.8, https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.8, Topo, Describe your software in plain text; get diagrams and documents and the __SHA_*__ values
# and commits the result to Formula/topo.rb in gautampachnanda101/homebrew-tap.
class Topo < Formula
  desc "Describe your software in plain text; get diagrams and documents"
  homepage "https://gautampachnanda101.github.io/topologue/"
  version "0.1.0-alpha.8"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.8/topo_Darwin_x86_64.tar.gz"
      sha256 "1d907897f643de45e87527c5197065725d8ba20c78968239c59b1a02cbd305fa"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.8/topo_Darwin_arm64.tar.gz"
      sha256 "e61b7e2d06f13454425df1fc4c3d17b2fdfbf451fedf1e918962d180a949636d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.8/topo_Linux_x86_64.tar.gz"
      sha256 "8731e83a8f6c3390a716ba1f7af49233c40ffc1c97adadd0b150285299d9b808"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.8/topo_Linux_arm64.tar.gz"
      sha256 "f80a00b81d3ad5084e87b6319d5548ffe4c0fe124bfcd51269d37a5bd808f459"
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
