# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.173"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.173/vg_0.18.173_darwin_arm64"
      sha256 "197771dc07a2344ed31bad5eb468f5e46e2fc525d31ad057d98413154c76ffaa"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.173/vg_0.18.173_darwin_amd64"
      sha256 "79ab8d8d94a06a6f2f7861f78076b8e707b6f5f5c9c4a0fff6b8d8a032302640"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.173/vg_0.18.173_linux_arm64"
      sha256 "302b598cdedc5b096e7eb337008d965963c0183f55437cf73da863849a7862d1"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.173/vg_0.18.173_linux_amd64"
      sha256 "18c1be021932d2a57467ac47df5380738d23438c3ed6bd3ce61c94acd1ca5d15"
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
