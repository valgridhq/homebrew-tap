# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.184"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.184/vg_0.18.184_darwin_arm64"
      sha256 "df85d336737b97db4d0f46c2a1d569b1a22373415bf1f3e41068aecfdef26d33"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.184/vg_0.18.184_darwin_amd64"
      sha256 "6f9a3c65583cd6b21ca87edb8f6383a5373420890988ef5f05a9ad2ffe6d7dfb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.184/vg_0.18.184_linux_arm64"
      sha256 "74b17e0a2337e08273b733a30fbd0abe4204fee5f89e3c0e6e8810c787cd387b"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.184/vg_0.18.184_linux_amd64"
      sha256 "c38b959054ec113061e5fb46440607468e5810ca2c393af3b3f2715d818c84ab"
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
