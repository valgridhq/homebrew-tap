# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.132"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.132/vg_0.18.132_darwin_arm64"
      sha256 "1630b3044f23837cc6c061633345f7641f78bb37fde0cb77550819b3641934f4"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.132/vg_0.18.132_darwin_amd64"
      sha256 "2f4f1e709158ed214b48bc2e6d1b618f14955b5e0f5c97a9c594ed72654229ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.132/vg_0.18.132_linux_arm64"
      sha256 "c5d4a62ad937fc0f0dab91849b2fb37a0e011df057c576dc93736ad744d417dc"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.132/vg_0.18.132_linux_amd64"
      sha256 "393c8f657b65cbca745b17535bce4a371f5121d773e18e43f21f60a4637cc517"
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
