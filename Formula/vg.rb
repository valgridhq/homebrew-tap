# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.162"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.162/vg_0.18.162_darwin_arm64"
      sha256 "7b8708b464289c76e4df3d3144a636a6ec5ed589fca716cd6159720c28494c46"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.162/vg_0.18.162_darwin_amd64"
      sha256 "602c2b00074662419ba7c4379f9a6cecf39eaa1746a17878356fbe88382ae6d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.162/vg_0.18.162_linux_arm64"
      sha256 "4979178bbb22cfd9a8665e7506c3311a0987791b2c156947449b830cb48f4cd9"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.162/vg_0.18.162_linux_amd64"
      sha256 "11b890dd0863eaf1e83bb141dd5b583569d28d80cdb4775f1a269efed0a16928"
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
