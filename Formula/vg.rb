# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.120"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.120/vg_0.18.120_darwin_arm64"
      sha256 "d5be269c8c29765992f7112885d9711cd9374de824e45cee1835c057f8eec2c7"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.120/vg_0.18.120_darwin_amd64"
      sha256 "e8368bbc06b2415779868c162b6be375c9dfc0ef5375ae313d550db25f752515"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.120/vg_0.18.120_linux_arm64"
      sha256 "b05a7b92e86582d660de64c97c1ebb8ecf3bdd2df9e2ca70dc69a3c72aa645b0"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.120/vg_0.18.120_linux_amd64"
      sha256 "a691a7249397a5868f5a4ab72b201fb3dd2c564b064f54860dffa84fcc54cdf9"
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
