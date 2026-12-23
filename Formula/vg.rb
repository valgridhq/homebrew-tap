# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.142"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.142/vg_0.18.142_darwin_arm64"
      sha256 "62379a4f65348b7bf015686b652e29d55de06c7fda49056ff0c25d2182581069"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.142/vg_0.18.142_darwin_amd64"
      sha256 "70f3b9b15255eadb1d14ac0a3bfec06317fdc27e389e78f740abc8d094d8405f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.142/vg_0.18.142_linux_arm64"
      sha256 "ee40889f03f5a4a7380c8962ad4d7339144ff3aa1116c0d660cf4dafaa3c79f4"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.142/vg_0.18.142_linux_amd64"
      sha256 "893bf324039c76a35c0e88a1a57e8f97b36664e2ec1428f810d9980876d9182f"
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
