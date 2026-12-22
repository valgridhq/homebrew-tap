# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.135"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.135/vg_0.18.135_darwin_arm64"
      sha256 "0555d960a92205ed358b61b7852e5a5ddf8b7955d99b8edd39c6d1a84e865017"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.135/vg_0.18.135_darwin_amd64"
      sha256 "f757a0a84c3a0d4829c34a4acb9c68964b21e385469547585212dabdce12d4fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.135/vg_0.18.135_linux_arm64"
      sha256 "4e8f3e6160f5e506e7192edc93db19accc416b64cb3de596346c606a002342c0"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.135/vg_0.18.135_linux_amd64"
      sha256 "7e18f35e4a6978cd82d52f562c217206738bec92273ce9488ef76652212923f6"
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
