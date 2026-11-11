class Fakeapxs < Formula
  desc "Shim apxs for use with macOS versions after Sierra"
  homepage "https://github.com/CamJN/fakeapxs"
  url "https://github.com/CamJN/fakeapxs/archive/refs/tags/v0.3.tar.gz"
  sha256 "ad235cb5d17cb3f927990d1074bd64c3287a3ee2ad6acb3100f90e4023ad4b55"
  license "Apache-2.0"
  revision 1
  head "https://github.com/CamJN/fakeapxs.git", branch: "main"

  # RUBOCOP: Disabled because homebrew is stupid
  uses_from_macos "httpd" # rubocop:disable FormulaAudit/UsesFromMacos

  def install
    inreplace "fakeapxs", "config_vars.mk >", "#{pkgshare}/config_vars.mk >"
    inreplace buildpath/"libtool", "/usr/local", prefix

    ["apr-config", "apu-config", "fakeapxs"].each do |file|
      chmod "ugo+x", buildpath/file
      bin.install file
    end

    libexec.mkpath
    libexec.install buildpath/"libtool"
    chmod "ugo+x", libexec/"libtool"

    pkgshare.install "config_vars.mk"
  end

  test do
    system bin/"fakeapxs", "-q", "APU_CONFIG"
  end
end
