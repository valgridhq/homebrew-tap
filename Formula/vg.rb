# Written by the release workflow; changes made here are overwritten.
class Vg < Formula
  desc "Command-line tool for Valgrid managed internal DNS"
  homepage "https://valgrid.io"
  version "0.18.171"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.171/vg_0.18.171_darwin_arm64"
      sha256 "ba081db19ea434346121e4226d0a65f26f5be7ac67e1ab4f64a597a2c798a349"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.171/vg_0.18.171_darwin_amd64"
      sha256 "35ea624cc9640eedd7aae2314f02191cec6f2c9b927a1e7316202f59b8038b23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.171/vg_0.18.171_linux_arm64"
      sha256 "482e7da0646cddb8643c1992e06b440d4295dd3da778a42600decbea2c8f5f90"
    end
    on_intel do
      url "https://github.com/valgridhq/homebrew-tap/releases/download/v0.18.171/vg_0.18.171_linux_amd64"
      sha256 "5e9ebcfd152fb85d4dc1c316f5acdbd0528209b1c3004b14ac25e294f6c5f063"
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
