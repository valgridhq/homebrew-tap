# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.174"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.174/vg_0.18.174_darwin_arm64"
      sha256 "74f750df731dc35474b372c20eb980addf04e7fda8c7ff048deacf0450dcc79b"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.174/vg_0.18.174_darwin_amd64"
      sha256 "355ec119e26c514f954e08a15345771753bb6a4c46239930eb2cc51a5bee4e77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.174/vg_0.18.174_linux_arm64"
      sha256 "c002ddbafc4c85c43a2b4bc7db7528d0f873793566977caa1406e46add99b9cd"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.174/vg_0.18.174_linux_amd64"
      sha256 "dc3308e7cccf7cb36603c47e7440c25fb917e85dec449cd92f3a8473c5cab58d"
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
