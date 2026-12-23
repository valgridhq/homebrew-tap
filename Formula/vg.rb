# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.163"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.163/vg_0.18.163_darwin_arm64"
      sha256 "357ffad09eb8158ed9ecfb81ee20aa07eeb43139ecdc0fcb92d4f76dcbd9b039"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.163/vg_0.18.163_darwin_amd64"
      sha256 "78a07756175e89861eda8ba9481980969d4168a8d126b10121f52885bd5b588a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.163/vg_0.18.163_linux_arm64"
      sha256 "2233abb5ad29f33935f2469d009c20adf06bf42c883a3116779810fa26c741ee"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.163/vg_0.18.163_linux_amd64"
      sha256 "63dd5f146d22088092a77fb1084fd259544e700544399304a92e92dbc1f6b70b"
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
