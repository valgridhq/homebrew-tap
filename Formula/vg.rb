# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.209"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.209/vg_0.18.209_darwin_arm64"
      sha256 "7302825b99805f1299648678a2168afe6d2047d689573742469952048592cad9"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.209/vg_0.18.209_darwin_amd64"
      sha256 "d07411c819cb29e180d8db357406742b996a5349eda327c832d2ce282a6f1636"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.209/vg_0.18.209_linux_arm64"
      sha256 "8d98ea8eba337a0d6cbe3c6ac95b80c7d14a819be9949826622b21caaf4c0e06"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.209/vg_0.18.209_linux_amd64"
      sha256 "75bb1456d2c8827ad483fd241971b6d773bab081aef5698ef29fb4cdde0b776c"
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
