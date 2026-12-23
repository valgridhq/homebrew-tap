# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.141"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.141/vg_0.18.141_darwin_arm64"
      sha256 "338acd67c56645fe901639e531fe089d7f131c52e800a50718e97f5e42b2b83f"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.141/vg_0.18.141_darwin_amd64"
      sha256 "b0f8a4e71122bbb5bed9382e78f04b79559627740a0f30a8fcebc2f73b8e06fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.141/vg_0.18.141_linux_arm64"
      sha256 "d23412e24c82fe3cb21c71331e49a1ad4868c068704b17a3bd840beef16f5571"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.141/vg_0.18.141_linux_amd64"
      sha256 "26a2e05d6df4fafb806f69af24322f59e0f96e3cdd49ef56a5b581b15b310408"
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
