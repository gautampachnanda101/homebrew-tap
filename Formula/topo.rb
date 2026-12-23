# typed: false
# frozen_string_literal: true

# Template: the release workflow fills in 0.1.0-alpha.12, https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.12, Topo, Describe your software in plain text; get diagrams and documents and the __SHA_*__ values
# and commits the result to Formula/topo.rb in gautampachnanda101/homebrew-tap.
class Topo < Formula
  desc "Describe your software in plain text; get diagrams and documents"
  homepage "https://gautampachnanda101.github.io/topologue/"
  version "0.1.0-alpha.12"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.12/topo_Darwin_x86_64.tar.gz"
      sha256 "8fb2d152c1501f7b2e3f8ba8a691a9170878a0f6db5bce4989e92ffa764312f8"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.12/topo_Darwin_arm64.tar.gz"
      sha256 "26c2f9704b99973fb47a40dbef323e6a43d6d849288ba54a226c237eecd2220c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.12/topo_Linux_x86_64.tar.gz"
      sha256 "82a8d8e9bae8e7fea8b39a24153a2536ad8b028ae88624b664245327abb12c0b"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.12/topo_Linux_arm64.tar.gz"
      sha256 "4b8bf8215daf4b45b7a9c81366cef8544c367ef8247a377e5ccdd1491799d5cb"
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
