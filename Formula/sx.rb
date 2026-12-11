class Sx < Formula
  desc "SSH connection manager and terminal UI for humans and AI agents"
  homepage "https://github.com/malkafen/sx"
  version "0.44.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.44.0/sx_darwin_arm64.tar.gz"
      sha256 "7d0663c960cfa2d6322b2f8832e81de28615be3be9e13163e5092cd569221cef"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.44.0/sx_darwin_amd64.tar.gz"
      sha256 "a6739744682b33d88a997247db584348696523a8b61d4e61abb67b20a9302016"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.44.0/sx_linux_arm64.tar.gz"
      sha256 "ef64625ee5e2650aa416f48680fa881ec32c8f2e16a066eaf8d1f8b71ffd2e98"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.44.0/sx_linux_amd64.tar.gz"
      sha256 "0446fcfe3961fc670458096cee42433c8447e31bb346270ece2c07b7a549403b"
    end
  end

  def install
    bin.install "sx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sx --version")
  end
end
