# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.234"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.234/vg_0.18.234_darwin_arm64"
      sha256 "92c0047801b20a5780f470380831415d34be04d8bfaed2978f00736a9c54d744"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.234/vg_0.18.234_darwin_amd64"
      sha256 "a2ce37f2e695ced1e0f3d7291e4ea96de13be6fefaf80edd8f2062be03ca6106"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.234/vg_0.18.234_linux_arm64"
      sha256 "b7f944f6a37489418c731ca7e18024664ec2aacd50ae2c0474c3b1b06eda2d12"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.234/vg_0.18.234_linux_amd64"
      sha256 "7819d979b69f950a3c6811c8ff5360543a4819be6f0429997c3144410ac414b5"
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
