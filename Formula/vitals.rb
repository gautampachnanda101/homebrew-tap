# typed: false
# frozen_string_literal: true

# Template — the release workflow substitutes 0.12.1, https://github.com/gautampachnanda101/vitals/releases/download/v0.12.1 and the
# __SHA_*__ placeholders and commits the result to Formula/vitals.rb in the tap.
class Vitals < Formula
  desc "Local-first system diagnostics: names your bottleneck and the fix"
  homepage "https://github.com/gautampachnanda101/vitals"
  version "0.12.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/gautampachnanda101/vitals/releases/download/v0.12.1/vitals_Darwin_x86_64.tar.gz"
      sha256 "0b30a00cbfd9550cc5a37d632b65f9d4270a74ccc1dc948ac40bbdf44b8c2242"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/vitals/releases/download/v0.12.1/vitals_Darwin_arm64.tar.gz"
      sha256 "9bcc02d1dcf7a1a7566674a46ea0b7beaa15f96bcb111f7a83165dacb0340461"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gautampachnanda101/vitals/releases/download/v0.12.1/vitals_Linux_x86_64.tar.gz"
      sha256 "8bf65db0a1d101072e85835604fb057f43ba3ef899e5fb8c9df3e4fda7f62450"
    end
    on_arm do
      url "https://github.com/gautampachnanda101/vitals/releases/download/v0.12.1/vitals_Linux_arm64.tar.gz"
      sha256 "f7d5b3ebdf7dcd28e51fab88a53a4d1e0d435b39fd1efbbdae2d3f8635d10776"
    end
  end

  def install
    bin.install "vitals"
    generate_completions_from_executable(bin/"vitals", "completion")
    # Vitals.app (roadmap item 004, macOS archives only) isn't installed
    # to /Applications — that's a Homebrew Cask's job, not a Formula's;
    # dropped in the keg's prefix instead, see caveats for how to use it.
    prefix.install "Vitals.app" if File.directory?("Vitals.app")
  end

  def caveats
    <<~EOS
      Get a verdict for this machine:
        vitals doctor

      Full guide:  vitals guide   |   per-command help:  vitals help <cmd>

      A double-clickable dashboard launcher is at:
        #{opt_prefix}/Vitals.app
      Copy it to /Applications if you want it there — Homebrew Formulae
      don't install GUI apps to /Applications themselves. It's unsigned;
      the first open needs right-click -> Open to get past Gatekeeper.
    EOS
  end

  test do
    assert_match "vitals", shell_output("#{bin}/vitals version")
    assert_match "doctor", shell_output("#{bin}/vitals help")
  end
end
