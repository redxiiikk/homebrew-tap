cask "dozy" do
  version "0.2.0"
  sha256 "e073f537ebf35291ea3967fb7ab4492d8839adf8acf24191d49cd59a6525861c"

  url "https://github.com/redxiiikk/homebrew-tap/releases/download/dozy-v#{version}/Dozy-#{version}-darwin-arm64.tar.gz"
  name "Dozy"
  desc "Local-first task tracking and time-boxing application"
  homepage "https://github.com/redxiiikk/dozy"

  depends_on arch: :arm64

  app "Dozy.app"

  postflight_steps do
    run "/usr/bin/codesign",
      args: [
        "--force",
        "--deep",
        "--sign",
        "-",
        "--entitlements",
        "{{staged_path}}/Dozy.entitlements.plist",
        "{{appdir}}/Dozy.app",
      ]
    run "/usr/bin/codesign",
      args: ["--verify", "--deep", "--strict", "{{appdir}}/Dozy.app"]
  end
end
