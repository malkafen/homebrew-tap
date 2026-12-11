class Sx < Formula
  desc "SSH connection manager and terminal UI for humans and AI agents"
  homepage "https://github.com/malkafen/sx"
  version "0.43.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.43.0/sx_darwin_arm64.tar.gz"
      sha256 "e50aaa14a921485b6ffc410e890b82b825b86f3b22c27760b7baa5ce34aa9691"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.43.0/sx_darwin_amd64.tar.gz"
      sha256 "1830bc8cec94e849b5e3dae9a465e9803dccad95d4851c28157c336cee5f0b30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.43.0/sx_linux_arm64.tar.gz"
      sha256 "1dee7e27b6f6ebe067e9a8ba1b7e8069eb89aafe15d90a6abeddff66f5960dc9"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.43.0/sx_linux_amd64.tar.gz"
      sha256 "b99e19d6021e139cf88640bd54a68e0b38b5f661881bf6d90256bad9f4610c8d"
    end
  end

  def install
    bin.install "sx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sx --version")
  end
end
