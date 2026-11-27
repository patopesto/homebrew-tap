cask "multiviewer" do
  version "1.2.0"
  sha256 arm:          "37020d9baddc0c5dfa820a8bf1e8ec9ed87e71122c6b77a39699ca109847cb41",
         arm64_linux:  "feac3fd3eb54429b9de53904287cfcb8d9f972e2bc2b437dfcffc7324c3210c0",
         x86_64_linux: "5c5a53a51ae2475f3a8b75c294fa08f088aa8f226c12ec3ad5c4542b28f63554"

  arch arm:   "arm64",
       intel: on_system_conditional(linux: "amd64")
  os  macos: "darwin",
      linux: "linux"
  url_end = on_system_conditional macos: "dmg",
                                  linux: "AppImage"
      
  on_macos do
    depends_on arch: :arm64

    app "Multiviewer.app"
  end

  on_linux do
    app_image "Multiviewer_v#{version}_linux_#{arch}.AppImage", target: "Multiviewer.AppImage"
  end

  url "https://gitlab.com/api/v4/projects/patopest%2Fmultiviewer/packages/generic/multiviewer/v#{version}/Multiviewer_v#{version}_#{os}_#{arch}.#{url_end}"

  name "Multiviewer"
  desc "A multi-protocol video monitoring tool"
  homepage "https://gitlab.com/patopest/multiviewer"

  livecheck do
    url "https://gitlab.com/patopest/multiviewer.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
