cask "omlx" do
  version "0.8.5.dev1"
  sha256 '628e109953c9a72d699038247f1d5706c4bab4579579de14a744472071f448bc'

  url "https://github.com/jundot/omlx/releases/download/v#{version}/oMLX-#{version}-macos26-27.dmg"

  name "oMLX"
  desc "LLM inference server optimized for Apple Silicon"
  homepage "https://github.com/jundot/omlx"

  depends_on macos: :tahoe
  depends_on arch: :arm64

  cli_path = "oMLX.app/Contents/MacOS/omlx-cli"
  plist_path = "{{caskroom_path}}/sh.brew.omlx.plist"

  app "oMLX.app"
  binary cli_path, target: "omlx"

  postflight_steps do
    mkdir_p "{{caskroom_path}}"
    write_file plist_path, <<~PLIST
    <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
    <plist version="1.0">
    <dict>
      <key>Label</key>
      <string>sh.brew.omlx</string>

      <key>ProgramArguments</key>
      <array>
        <string>{{appdir}}/oMLX.app/Contents/MacOS/omlx-cli</string>
        <string>serve</string>
        <string>--model-dir</string>
        <string>/Users/{{user}}/.config/omlx/models</string>
        <string>--base-path</string>
        <string>/Users/{{user}}/.config/omlx</string>
        <string>--port</string>
        <string>11434</string>
      </array>

      <key>KeepAlive</key>
      <true/>

      <key>WorkingDirectory</key>
      <string>{{HOMEBREW_PREFIX}}/var</string>

      <key>StandardOutPath</key>
      <string>{{HOMEBREW_PREFIX}}/var/log/omlx.log</string>

      <key>StandardErrorPath</key>
      <string>{{HOMEBREW_PREFIX}}/var/log/omlx.log</string>

      <key>EnvironmentVariables</key>
      <dict>
        <key>PATH</key>
        <string>{{HOMEBREW_PREFIX}}/bin:{{HOMEBREW_PREFIX}}/sbin:/usr/bin:/bin:/usr/sbin:/sbin</string>
      </dict>
    </dict>
    </plist>
  PLIST
  end

  zap trash: [ plist_path ]
end
