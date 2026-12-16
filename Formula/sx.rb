class Sx < Formula
  desc "SSH connection manager and terminal UI for humans and AI agents"
  homepage "https://github.com/malkafen/sx"
  version "0.46.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.46.0/sx_darwin_arm64.tar.gz"
      sha256 "d8eaa20d0893e77ea2535ae21e715ee005f6edc8b845c74f9ef2cd6c9c1828ae"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.46.0/sx_darwin_amd64.tar.gz"
      sha256 "674eba9ea3255677317eeffa576c5c6b4faeb0241d7f0002fcfa77c4f9b46877"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.46.0/sx_linux_arm64.tar.gz"
      sha256 "6a04a9d76e4a27b28e25b58b94b5c5d86a59c6b0f61f6572f54cefe9553feb1b"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.46.0/sx_linux_amd64.tar.gz"
      sha256 "1099fd1eec019a8e7bcf7007eeb3307bb85d781d23cdd15bfa4b7560ed1f5875"
    end
  end

  def install
    bin.install "sx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sx --version")
  end
end
