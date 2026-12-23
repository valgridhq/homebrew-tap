# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.156"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.156/vg_0.18.156_darwin_arm64"
      sha256 "7427112894027134ef8d93432e6422090eb4e9db002b4f68ffe454bf98e366b7"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.156/vg_0.18.156_darwin_amd64"
      sha256 "281e637bd58ffd29a083b80a69e9c9f7280a85f089d611ba350e96dfc31a66d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.156/vg_0.18.156_linux_arm64"
      sha256 "e1464b0f68041ff23aab49fe630ea0513d91a2ea14e3d60d67a9235d46a486ef"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.156/vg_0.18.156_linux_amd64"
      sha256 "dd410805ccf27cab1bb11c78fa903efcbd4318bbd1f017b05afeabd3e76b83b6"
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
