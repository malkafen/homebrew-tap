class Sx < Formula
  desc "SSH connection manager and terminal UI for humans and AI agents"
  homepage "https://github.com/malkafen/sx"
  version "0.47.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.47.0/sx_darwin_arm64.tar.gz"
      sha256 "6efbcc618b24794cba03d5a0f70e54c0bde06990e55b468566fa00c12aa7b62c"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.47.0/sx_darwin_amd64.tar.gz"
      sha256 "f5fae4f5febf9f6f559f58cbdb333f6bf8f5bdb71c313146a5ecee6995d20f12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.47.0/sx_linux_arm64.tar.gz"
      sha256 "53532b51796cd3612780566c179fca7e1be90cef0cf3fd01223aa3e34cf4d0c0"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.47.0/sx_linux_amd64.tar.gz"
      sha256 "484e52df7b6596f1c13d9248a011b3b5142f95f195f16f60e06be7faff44fb82"
    end
  end

  def install
    bin.install "sx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sx --version")
  end
end
