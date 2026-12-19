cask "dozy" do
  version "0.1.5"
  sha256 "58a129fcee15c8cc7a66dc716d0822dcb6f986e2b102a1fc26c52391d805caba"

  url "https://github.com/redxiiikk/homebrew-tap/releases/download/dozy-v#{version}/Dozy-#{version}-darwin-arm64.tar.gz"
  name "Dozy"
  desc "Local-first task tracking and time-boxing application"
  homepage "https://github.com/redxiiikk/dozy"

  depends_on arch: :arm64

  app "Dozy.app"

  postflight do
    system_command "/usr/bin/codesign",
      args: [
        "--force",
        "--deep",
        "--sign",
        "-",
        "--entitlements",
        "#{staged_path}/Dozy.entitlements.plist",
        "#{appdir}/Dozy.app",
      ]
    system_command "/usr/bin/codesign",
      args: ["--verify", "--deep", "--strict", "#{appdir}/Dozy.app"]
  end
end
