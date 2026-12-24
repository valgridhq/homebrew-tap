# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.172"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.172/vg_0.18.172_darwin_arm64"
      sha256 "086b306310f49d7b8b4efe1e8e93e4448c640e6db9fafe7d4b984113bc0adfdd"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.172/vg_0.18.172_darwin_amd64"
      sha256 "a0ec2593074b5a02380597dbb7b58323c7314db82648cc88414b6b9485c8be81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.172/vg_0.18.172_linux_arm64"
      sha256 "37a1ef436da348d34b5953f1ab273ee37261ae6f9000b804ed7b432f8ad2ef81"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.172/vg_0.18.172_linux_amd64"
      sha256 "a2678a8137a557461fa33baae6ec7c2e468c5b9c72b37c2428fc59f6ac312360"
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
