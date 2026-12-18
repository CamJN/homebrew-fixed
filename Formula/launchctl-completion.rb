class LaunchctlCompletion < Formula
  desc "Bash completion for Launchctl"
  homepage "https://github.com/CamJN/launchctl-completion"
  url "https://github.com/CamJN/launchctl-completion/archive/refs/tags/v2.1.tar.gz"
  sha256 "f3059bdfe96fef9a52fdf94a02e31faa86d234e748188e236d7f7d7684c974ce"
  license "MIT"

  depends_on "CamJN/fixed/segment-dumper"
  depends_on "fd"

  deny_network_access!

  def install
    bash_completion.install "launchctl-completion.sh" => "launchctl"
  end

  test do
    assert_match "-F _launchctl",
                 shell_output("bash -c 'source #{bash_completion}/launchctl && complete -p launchctl'")
  end
end
