# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.126"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.126/vg_0.18.126_darwin_arm64"
      sha256 "3d770eab6c5e5ea4035126f30e5daee8daf9fdcadd8655b33b4c159cc28385fa"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.126/vg_0.18.126_darwin_amd64"
      sha256 "865ab155da3e04ccc9565041742ffc8fc7154484569e0137c6403b568d89eb3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.126/vg_0.18.126_linux_arm64"
      sha256 "a10e8e6667ac27651149665e3a32e87750e2a733a08423c7b5343bf32161ade0"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.126/vg_0.18.126_linux_amd64"
      sha256 "2189e0c0245ed388e4c1af70f3d5d4a0ba22b809d0963cded813cbc72df78392"
    end
  end

  def install
    # The download is the bare binary, without its executable bit.
    bin.install Dir["vg_*"].first => "vg"
    chmod 0755, bin/"vg"
    generate_completions_from_executable(bin/"vg", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vg version")
  end
end
