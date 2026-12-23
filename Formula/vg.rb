# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.149"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.149/vg_0.18.149_darwin_arm64"
      sha256 "8da64d3cdf5ca4a472df0aad941f0210bbc6a11ba03728d1f07b260b1a2c8ac6"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.149/vg_0.18.149_darwin_amd64"
      sha256 "586fe76a7d63f343e799fec9d7c31619aec89dea79f3dae302c7d680c24d87e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.149/vg_0.18.149_linux_arm64"
      sha256 "d649e350212e996d13e1482128dd3cc3467b23db57c08daefded97180da25ec2"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.149/vg_0.18.149_linux_amd64"
      sha256 "23e790c08f5933ba732da2ba840db8378ab38157392b5f92b22aed868595fda1"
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
