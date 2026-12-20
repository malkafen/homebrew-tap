class Sx < Formula
  desc "SSH connection manager and terminal UI for humans and AI agents"
  homepage "https://github.com/malkafen/sx"
  version "0.49.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.49.0/sx_darwin_arm64.tar.gz"
      sha256 "1cf8deddedd7ebc9e147620087ef20ddd15c7d01a98f932f1ef197e34925e7f1"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.49.0/sx_darwin_amd64.tar.gz"
      sha256 "50c92b04afd8792a5cfa967af1306f5442cbb574f6e520bbb8a11949cea86e29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.49.0/sx_linux_arm64.tar.gz"
      sha256 "c67dce23c5a1e2fb08732859de6303029811a70933140f0cb81ea93b7acca7ef"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.49.0/sx_linux_amd64.tar.gz"
      sha256 "7f97bfe9cd39540233377e27b93c676cc10e9fb2507154bf0b58a8965d114aa1"
    end
  end

  def install
    bin.install "sx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sx --version")
  end
end
