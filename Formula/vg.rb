# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.233"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.233/vg_0.18.233_darwin_arm64"
      sha256 "2ddb29e801ac2b8d41ce98063a7141ae3aff6f16c1c852c22aa66c9e9a47ca20"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.233/vg_0.18.233_darwin_amd64"
      sha256 "afa1a05ad5030e8ce833d3161da14e915f94980f2d8cf458fcf480909260651c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.233/vg_0.18.233_linux_arm64"
      sha256 "8b6cac79698c0973bcbc1bfa4ee7782140f9eec8dc1b860737169fca6eef561b"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.233/vg_0.18.233_linux_amd64"
      sha256 "9c961aca1f52377794de81d59e12b5ed2acb1d361bda6ccd6d30366ac5ffe735"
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
