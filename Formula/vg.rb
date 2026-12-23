# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.147"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.147/vg_0.18.147_darwin_arm64"
      sha256 "ad5778b1c3f830d7336989aa6db12958f1006dda48873d2c7062c703aa539eff"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.147/vg_0.18.147_darwin_amd64"
      sha256 "46c46e72a8ea90be7094f075d9d7262eb8059616f29546a33183dfc5abcedfed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.147/vg_0.18.147_linux_arm64"
      sha256 "4f16465dacb9c867988ff9d209f87ee0cf6aaf49b22c6e47a44124587411fe19"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.147/vg_0.18.147_linux_amd64"
      sha256 "7ffdcb31f54c68196eb11945ff517e43c696b00dac8cec1e240e8ae96644ab19"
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
