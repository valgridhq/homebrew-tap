# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.198"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.198/vg_0.18.198_darwin_arm64"
      sha256 "6980f3bab7d82b6e703c0f3aa9d9d1aefd4b2a99d498441701ae30ec5d2a0401"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.198/vg_0.18.198_darwin_amd64"
      sha256 "8a4fc41ce9c43c9455756c4b5cd39eb4032b9fe4a819ab6f40d8cd5b45af10ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.198/vg_0.18.198_linux_arm64"
      sha256 "10c49f643efede2c4921a04998073d570e86f967703f4e1246c7c60e62767564"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.198/vg_0.18.198_linux_amd64"
      sha256 "41ad081ce7be4623202bd21c745a127a97c8d7cfd250ceb8e0f6439390339d3b"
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
