# homebrew/cask の alacritty（Casks/a/alacritty.rb）の写し。
# 公式は Gatekeeper の検査を通らないため 2026-09-01 に無効化された（上流は公証を取る予定が無い）。
# 写しでは disable! を外し、postflight で隔離の印（com.apple.quarantine）を外す。
# 印が残ると、署名が ad-hoc のアプリは起動を止められるため。代わりにこのアプリは Gatekeeper の検査を受けない。
# 版を上げるときは version と sha256 を書き換える（sha256 は配布元の dmg を shasum -a 256 で取る）。
cask "alacritty" do
  version "0.17.0"
  sha256 "ad8d7de35fb38e43184776cac6dfee05ca325caa0b6639a06a55e54e4b026620"

  url "https://github.com/alacritty/alacritty/releases/download/v#{version}/Alacritty-v#{version}.dmg"
  name "Alacritty"
  desc "GPU-accelerated terminal emulator"
  homepage "https://github.com/alacritty/alacritty/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Alacritty.app"
  binary "#{appdir}/Alacritty.app/Contents/MacOS/alacritty"
  binary "#{appdir}/Alacritty.app/Contents/Resources/61/alacritty",
         target: "#{ENV.fetch("TERMINFO", "~/.terminfo")}/61/alacritty"
  binary "#{appdir}/Alacritty.app/Contents/Resources/61/alacritty-direct",
         target: "#{ENV.fetch("TERMINFO", "~/.terminfo")}/61/alacritty-direct"
  manpage "#{appdir}/Alacritty.app/Contents/Resources/alacritty.1.gz"
  manpage "#{appdir}/Alacritty.app/Contents/Resources/alacritty.5.gz"
  manpage "#{appdir}/Alacritty.app/Contents/Resources/alacritty-msg.1.gz"
  manpage "#{appdir}/Alacritty.app/Contents/Resources/alacritty-bindings.5.gz"
  bash_completion "#{appdir}/Alacritty.app/Contents/Resources/completions/alacritty.bash"
  zsh_completion "#{appdir}/Alacritty.app/Contents/Resources/completions/_alacritty"
  fish_completion "#{appdir}/Alacritty.app/Contents/Resources/completions/alacritty.fish"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Alacritty.app"]
  end

  zap trash: [
    "~/Library/Preferences/org.alacritty.plist",
    "~/Library/Saved Application State/org.alacritty.savedState",
  ]
end
