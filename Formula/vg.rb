# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.199"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.199/vg_0.18.199_darwin_arm64"
      sha256 "5b8e31e5559568ffe77bb6cd7ad3e1be94e2c76693682a40da1b2a558190b099"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.199/vg_0.18.199_darwin_amd64"
      sha256 "55c2bd5f79c3fca7e97cbfa1feab4a7718cf79f6ad48bf95887e88a6d93467c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.199/vg_0.18.199_linux_arm64"
      sha256 "aa80573337d504e2cf7bf1937073a66884d5117ef02ca8d1fa1d7014866f2b5f"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.199/vg_0.18.199_linux_amd64"
      sha256 "d3878e54d955268e3748ddf5446dfe0d1e4db0bd0fb61ccfe1dfed85ee810241"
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
