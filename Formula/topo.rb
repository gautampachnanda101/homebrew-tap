# typed: false
# frozen_string_literal: true

# Template: the release workflow fills in 0.1.0-alpha.9, https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.9, Topo, Describe your software in plain text; get diagrams and documents and the __SHA_*__ values
# and commits the result to Formula/topo.rb in gautampachnanda101/homebrew-tap.
class Topo < Formula
  desc "Describe your software in plain text; get diagrams and documents"
  homepage "https://gautampachnanda101.github.io/topologue/"
  version "0.1.0-alpha.9"
  license "BUSL-1.1"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.9/topo_Darwin_x86_64.tar.gz"
      sha256 "84d48f1a58cc37947d86eec697f8018a116c194d6ec94b126c20be77f7f0be2a"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.9/topo_Darwin_arm64.tar.gz"
      sha256 "40319d8de9a43df7709f7b65accd02044cb1a3c9f511c5ac433162bd86c0a552"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.9/topo_Linux_x86_64.tar.gz"
      sha256 "62b364071e684d43a47611ad75029b792bf16b4a5d51bd7c415a404abf7419c9"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/topologue/releases/download/v0.1.0-alpha.9/topo_Linux_arm64.tar.gz"
      sha256 "3b9d2bc0e98e393a4180a4ee701a5d347fa136a6e67fb755b3ecabbd34040671"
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
