class Sx < Formula
  desc "SSH connection manager and terminal UI for humans and AI agents"
  homepage "https://github.com/malkafen/sx"
  version "0.45.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.45.0/sx_darwin_arm64.tar.gz"
      sha256 "2e50f49deb068232e78e20bdfdf75cb65761d39290fd0821ce2d38490f7fcc46"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.45.0/sx_darwin_amd64.tar.gz"
      sha256 "f6302f552e90c1c456e02a1ecfa6359f519d53b538040aab0ff7a6901027b70b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.45.0/sx_linux_arm64.tar.gz"
      sha256 "80050286a15e1e5e89806639935cd3da9b19e868f7e9aaea79dd6e9ceeac0b91"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.45.0/sx_linux_amd64.tar.gz"
      sha256 "df7f378a39139fc15c06ad604ac108e2fe6a4fc1b7e5a7bc8648ecdfb2fbbfc9"
    end
  end

  def install
    bin.install "sx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sx --version")
  end
end
