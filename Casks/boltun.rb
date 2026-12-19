cask "boltun" do
  version "0.10.0"
  sha256 "35ff41cf825fbd84ddd0b694ee43a5b4a079205c00b2259520fd7ceab5803cfd"

  url "https://github.com/malkafen/boltun/releases/download/v#{version}/Boltun-v#{version}-macos-arm64.zip"
  name "Boltun"
  desc "Native Mattermost client for Apple Silicon"
  homepage "https://github.com/malkafen/boltun"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Boltun.app"
end
