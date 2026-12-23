# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.153"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.153/vg_0.18.153_darwin_arm64"
      sha256 "e6a67e5b5a504f926b74ebcbabc682073525c2155fd82cbe74a2be592432480d"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.153/vg_0.18.153_darwin_amd64"
      sha256 "128b6f3cb95a9379bfd3f03eab83a0ee5e80764a0e06500d2231bbe3db038ef0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.153/vg_0.18.153_linux_arm64"
      sha256 "b48ef8c9673c975f8534326db430630697d43d95f7c5a7f1bf3ddf4835b32b63"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.153/vg_0.18.153_linux_amd64"
      sha256 "cb6218074d679bee6526e960b746a11c31315eeb816d391c29cab01548e23ae9"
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
