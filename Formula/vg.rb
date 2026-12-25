# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.195"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.195/vg_0.18.195_darwin_arm64"
      sha256 "c0287a47186611118a7194b6951c912f6ec782d482310fea20550aed5e29a44e"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.195/vg_0.18.195_darwin_amd64"
      sha256 "4ade0b99e7f4e06e0ac7933cf9080993cc2e91516e918c18a4e26469bb82ced3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.195/vg_0.18.195_linux_arm64"
      sha256 "ce0a2b323cbfe259c6f4bee205b79f49cd02aa119f993cf36599c3e737478d16"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.195/vg_0.18.195_linux_amd64"
      sha256 "a8b4d6c4604da4d37f9c09b6ccb0b71b242e8569ec5307ff0f0055f79c33b588"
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
