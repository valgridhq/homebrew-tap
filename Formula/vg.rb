# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.138"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.138/vg_0.18.138_darwin_arm64"
      sha256 "3a7999bb72cb81b6c4b93a491f01dbc4972af8a7bfe043857ec1af877468df0e"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.138/vg_0.18.138_darwin_amd64"
      sha256 "41589be47aec0a462e3fadd5950cc9f76772682b7ec39f3e0b581a403063f572"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.138/vg_0.18.138_linux_arm64"
      sha256 "20c742206b62d6d6d7f3b8dece23e434c7458bb01780046aa3d4cb609bd62928"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.138/vg_0.18.138_linux_amd64"
      sha256 "c73dd0449d88ce05024cac2cc316826b61ef5879eb560fb9c3fdafabc7e503ea"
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
