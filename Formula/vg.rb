# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.167"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.167/vg_0.18.167_darwin_arm64"
      sha256 "7721c061f0e3dbdcd9d2c3b226b39ed66c26044f632a5fa1efb7baefec018d5b"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.167/vg_0.18.167_darwin_amd64"
      sha256 "6020647b745ea25062f1907bf0658bcf5587bd1c587fcfee74b689b16acec55d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.167/vg_0.18.167_linux_arm64"
      sha256 "895e85632c3c1770eae05714980eec156d09190bb043068a41a97dce28e203fa"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.167/vg_0.18.167_linux_amd64"
      sha256 "e78bf8235ef623999e1795dadbf1a1bb32b4c635aa409d5c13ec54ee88ab4052"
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
