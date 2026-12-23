# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.152"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.152/vg_0.18.152_darwin_arm64"
      sha256 "51f8443ae46dcbaa4a637fa20228a061cc93746687909799d3f6b81462f8b49d"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.152/vg_0.18.152_darwin_amd64"
      sha256 "5af6d9a3385e64e7f5a3e939865d457d2320d787244204e19c29e120969dd597"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.152/vg_0.18.152_linux_arm64"
      sha256 "d49bdfc8ce9ec26e56c9c72d2e68c84cdbf4f35034e8dd95e94fae717f2838cf"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.152/vg_0.18.152_linux_amd64"
      sha256 "40385d27eed0c4e924b553edd09ee169ca48fe208164bca3a9b165bcae6bb5a5"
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
