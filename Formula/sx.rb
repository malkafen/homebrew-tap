class Sx < Formula
  desc "SSH connection manager and terminal UI for humans and AI agents"
  homepage "https://github.com/malkafen/sx"
  version "0.45.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.45.3/sx_darwin_arm64.tar.gz"
      sha256 "dc5dbf468edba5d62098e39a92e3fd8c8911cacfb3009d4178d824376658357e"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.45.3/sx_darwin_amd64.tar.gz"
      sha256 "f82e7ee198a97e7c202a9a761ba96f56397211f40af1974bd79df44d8568486b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.45.3/sx_linux_arm64.tar.gz"
      sha256 "08cd0be98a6e5afa7bd91a30b57fd7607841f60d67b40c88e355e61c40a6c0fc"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.45.3/sx_linux_amd64.tar.gz"
      sha256 "c201035020d72553b24902a343ae376fcd640f1df9c527777f88f238e9579067"
    end
  end

  def install
    bin.install "sx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sx --version")
  end
end
