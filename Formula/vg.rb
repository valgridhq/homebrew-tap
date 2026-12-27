# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.223"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.223/vg_0.18.223_darwin_arm64"
      sha256 "e04937a3874febe3ab82ec2d1e9a13470a0f6df6e058d32b3e709697f827f921"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.223/vg_0.18.223_darwin_amd64"
      sha256 "e8c303fb63b7d8499af8979b3f04b7fb6c5bede997a4adf1f223e70d0ae325b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.223/vg_0.18.223_linux_arm64"
      sha256 "ccc137ebc5b41c59ab84984b5329a5cfb050217f5dfe685edad21b5090b56bf7"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.223/vg_0.18.223_linux_amd64"
      sha256 "98274f28be955bf8fc3c1d405dd6b42c465d8c64b8f73927dbcf72b5e8d11809"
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
