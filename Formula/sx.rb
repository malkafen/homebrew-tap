class Sx < Formula
  desc "SSH connection manager and terminal UI for humans and AI agents"
  homepage "https://github.com/malkafen/sx"
  version "0.45.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.45.2/sx_darwin_arm64.tar.gz"
      sha256 "10c1caf9500b82bb950f7eebfef6eae49f90d627a443c890b055e5d2747757bd"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.45.2/sx_darwin_amd64.tar.gz"
      sha256 "ad4139702781f74bc2f4bab18f43a76b3d7e39715e09d8451abbeca00a999560"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.45.2/sx_linux_arm64.tar.gz"
      sha256 "d405ea8786279911172e0f70d26e761964e565180399e7bdf57ffbe9b51892ee"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.45.2/sx_linux_amd64.tar.gz"
      sha256 "a96957d72479e69d15b1499807114e07fec10313c6364bad17d520e1425ed9a6"
    end
  end

  def install
    bin.install "sx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sx --version")
  end
end
