# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.229"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.229/vg_0.18.229_darwin_arm64"
      sha256 "1ada5d21a8007dd819f8b3287ea19bdc5cbba34494542f8b1e11b64b962715ba"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.229/vg_0.18.229_darwin_amd64"
      sha256 "7c8acf85500b90e0d384f2a8a5da7c73a6b7a726db78d35065467e65493ea3ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.229/vg_0.18.229_linux_arm64"
      sha256 "f6ceb8c32bdf886d9854959a22c75901ba06ec2b913f2b3e35e28f65d9bf9e08"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.229/vg_0.18.229_linux_amd64"
      sha256 "3eb640df55180102e1f8462425bee28b58ea0ba46f2d2d00fab57fc215d8a298"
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
