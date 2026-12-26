# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.207"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.207/vg_0.18.207_darwin_arm64"
      sha256 "1ace216fd9a3391ae830df0c058dce64f4c7056c6696b89e36bed50b5e389803"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.207/vg_0.18.207_darwin_amd64"
      sha256 "acf6d9d086661f74b644110830ef49a5fdf6c9baa09b92534077255b7ed79410"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.207/vg_0.18.207_linux_arm64"
      sha256 "40edc962511514f9d8d9f4fdc7afaf404dc2362ec05a4ae6610ffce1d7b13e1e"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.207/vg_0.18.207_linux_amd64"
      sha256 "743dda82b20bcd78eb0f1d488e902529d0881a561ec9dd2af161ce51e90c33ca"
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
