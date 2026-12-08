tap "camjn/fixed", "https://github.com/CamJN/homebrew-fixed", trusted: true
tap "openai/tools", "https://github.com/openai/homebrew-tools", trusted: true if ENV["HOMEBREW_PHYSICAL_PROCESSOR"] == "arm64"
tap "getargv/tap", "https://github.com/getargv/homebrew-tap", trusted: true
tap "oven-sh/bun", "https://github.com/oven-sh/homebrew-bun", trusted: true
tap "phusion/passenger-enterprise", "https://github.com/phusion/homebrew-passenger-enterprise", trusted: true
tap "darrylmorley/whatcable", "https://github.com/darrylmorley/whatcable", trusted: true

# untap "homebrew/core"
# untap "homebrew/bundle"
# untap "homebrew/services"

# required by brew itself
brew "gh"
brew "mas"

# bash
brew "bash"
brew "bash-completion@2"
brew "bash-git-prompt"
brew "bundler-completion"
brew "gem-completion"
brew "maven-completion"
brew "rails-completion"
brew "rake-completion"
brew "ruby-completion"

# emacs
brew "aspell"
brew "bash-language-server"
brew "docker-language-server"
brew "emacs"
brew "gopls"
brew "jdtls"
brew "pyright"
brew "rust-analyzer"
brew "shellcheck"
brew "superhtml"
brew "typescript-language-server"
brew "yaml-language-server"
brew "actionlint"

# docker
brew "colima"
brew "docker"
brew "docker-buildx"
brew "docker-compose"
brew "docker-credential-helper"

# dev
brew "bear"
brew "camjn/fixed/fakeapxs" # tiny_php
brew "camjn/fixed/tiny_php"
brew "criterion"
brew "difftastic"
brew "dotnet"
brew "doxygen"
brew "geckodriver"
brew "getargv/tap/libgetargv"
brew "git-delta"
brew "go"
brew "hyperfine"
brew "imagemagick" # rails
brew "llvm"
brew "mailpit"
brew "maven"
brew "nginx"
brew "node"
brew "openjdk"
brew "openssl@4"
brew "oven-sh/bun/bun"
brew "phusion/passenger-enterprise/passenger-enterprise"
brew "pkgconf"
brew "postgresql@19", link: true
brew "python@3.15"
brew "rbenv"
brew "rbenv-default-gems"
brew "rustup"
brew "swift-format"
brew "swiftly"
brew "wasm-pack"

# passenger dev
brew "gpgme"
brew "wrk"
brew "ansible"

# heartwork dev
brew "ghostscript"
brew "vips"

# general
brew "awscli"
brew "bat"
brew "camjn/fixed/alias-path"
brew "camjn/fixed/segment-dumper"
brew "camjn/fixed/top-notch"
brew "dnsmasq"
brew "dust"
brew "eza"
brew "fd"
brew "ffmpeg"
brew "getargv/tap/getargv"
brew "gnupg"
brew "google-authenticator-libpam"
brew "htmlq"
brew "hyfetch"
brew "jless"
brew "nmap"
brew "pigz"
brew "pinentry-mac"
brew "pngcrush"
brew "ripgrep"
brew "transmission-cli"
brew "tree"
brew "trurl"
brew "wget"
brew "wireshark"
brew "xz"
brew "yt-dlp"

if ENV["HOMEBREW_PHYSICAL_PROCESSOR"] == "arm64"
  mas "Keynote", id: 361285480
  mas "Numbers", id: 361304891
  mas "Pages", id: 361309726
  mas "Pixelmator Pro", id: 1289583905
  mas "Reeder", id: 1529448980
  mas "Xcode", id: 497799835
  # mas "Apple Configurator 2", id: 1037126344
end
mas "1Blocker", id: 1365531024

cask_args appdir: "/Applications", language: "en-CA"

# cask 'sketch' # cannot use latest version with my license... https://download.sketch.com/sketch-75-129697.zip
cask "1password-cli"
cask "firefox@developer-edition"
cask "tower"

if ENV["HOMEBREW_PHYSICAL_PROCESSOR"] == "arm64"
  # remove once lima's macos support improves
  brew "openai/tools/tart"
  brew "darrylmorley/whatcable/whatcable-cli"
else
  cask "1password@7" # 1password 8 is electron crap
end
