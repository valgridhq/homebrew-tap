# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.179"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.179/vg_0.18.179_darwin_arm64"
      sha256 "2e37b75cec7878b9203998dfa6080aa1447ebb56f0cba51e404c3d2ca2206818"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.179/vg_0.18.179_darwin_amd64"
      sha256 "9ced20a4d33cfd33bca7c2b3ff4a800cd0c30486332d1e0c84951bf7264f127b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.179/vg_0.18.179_linux_arm64"
      sha256 "facaa9b7924c695bd30bad99898c67aa364aabc2941de9bd8955fb19bf0a9f8c"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.179/vg_0.18.179_linux_amd64"
      sha256 "1725b7b185570bd23c10c42dfbccc93d0e8f65880a2e3f2474929a4e9daef127"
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
