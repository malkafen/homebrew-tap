class Sx < Formula
  desc "SSH connection manager and terminal UI for humans and AI agents"
  homepage "https://github.com/malkafen/sx"
  version "0.48.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.48.0/sx_darwin_arm64.tar.gz"
      sha256 "64c03777c1d1b33263f3ba07ee4f792543021363ba2250dc0f4b9c82e6f4ee95"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.48.0/sx_darwin_amd64.tar.gz"
      sha256 "777c4fd938cc73ffcd8f66af4297e41f6f8ce67d8e5012c757926612c1ccb191"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.48.0/sx_linux_arm64.tar.gz"
      sha256 "3e7106d49e7f3977809786c50e6de4147a66b2bcbf471fc418d854d6511c120a"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.48.0/sx_linux_amd64.tar.gz"
      sha256 "f946505b09e8fdbfc3ee1b304ab8a5225b0f561756f1c14ceb485e806f749eba"
    end
  end

  def install
    bin.install "sx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sx --version")
  end
end
