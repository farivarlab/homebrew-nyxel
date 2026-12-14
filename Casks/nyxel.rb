cask "nyxel" do
  arch arm: "arm64", intel: "x86_64"

  version "0.6.0"
  sha256 arm:   "e481262ac2c875133f34b6e2bb34a72e6b178e342dda44f8bac1e60e7535c7e8",
         intel: "110006981ebaa956bc20e05fd114ffea09c2308333b491699372ae72b73e1c99"

  url "https://github.com/farivarlab/DICOM_Viewer/releases/download/v#{version}/Nyxel-#{version}-macos-#{arch}.zip"
  name "Nyxel DICOM Viewer"
  desc "Offline DICOM and NIfTI viewer with MPR and 3D volume rendering"
  homepage "https://github.com/farivarlab/DICOM_Viewer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Nyxel.app"

  zap trash: "~/Library/Application Support/Nyxel DICOM"

  caveats <<~EOS
    Nyxel is not signed with an Apple Developer ID or notarized. The first time you
    open it, macOS may say it cannot verify the developer: open System Settings >
    Privacy & Security and choose "Open Anyway" for Nyxel.

    Not For Diagnostic Use. Research and education software.
  EOS
end
