# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.138"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.138/vg_0.18.138_darwin_arm64"
      sha256 "4fe1b80a4c6079f6b184d2d2945b583544ab75310fa27c8b978c89bbb445ed99"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.138/vg_0.18.138_darwin_amd64"
      sha256 "364b46b2c01b35ae5313d528b0bbe17e12c9803e31a1b061f9cac38b6d054682"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.138/vg_0.18.138_linux_arm64"
      sha256 "a9b8e63077a829ebe81c6138e54fa0ce8eced25abe97be3a0ea29e532b4dcc76"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.138/vg_0.18.138_linux_amd64"
      sha256 "625f4194f21d932a58ec9f884f67109ce8944dded81653ea58dce62d76fcc021"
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
