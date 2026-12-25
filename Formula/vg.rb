# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.194"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.194/vg_0.18.194_darwin_arm64"
      sha256 "054c125cc1cb25db2163f6f879c77afd4c1d48c8ec6cbb0a842e5c8a4964c2b0"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.194/vg_0.18.194_darwin_amd64"
      sha256 "3f295bcab53be8887b860961b8ae3b455bfa23c82acb93ed378e6e864f825518"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.194/vg_0.18.194_linux_arm64"
      sha256 "d6a2a898f6b9e2c47e28b1fd89574ecc889ce1b9e738ce066d5cbd7066e11e3a"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.194/vg_0.18.194_linux_amd64"
      sha256 "f6248dbc94c0846737cfa3049d3ee43b12bb157db5f0c57f93586a725b2fd59c"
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
