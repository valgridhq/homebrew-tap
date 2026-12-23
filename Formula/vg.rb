# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.160"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.160/vg_0.18.160_darwin_arm64"
      sha256 "13f5b476de9620d0cec5c7f50d977681a45621615400bf357a51bc9a98eec448"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.160/vg_0.18.160_darwin_amd64"
      sha256 "a11f187618e12866426cd7e7fabf0e0aeb7fbf94c9995419627f2b4fb38403c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.160/vg_0.18.160_linux_arm64"
      sha256 "972a0ec0cefdd450f76eeec298bb2a382814531b3cc43b1660bf292279e789e3"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.160/vg_0.18.160_linux_amd64"
      sha256 "78f9bb322654dd650da66f323ca0812e050ee1700246f8ceb4e477654f39d589"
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
