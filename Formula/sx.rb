class Sx < Formula
  desc "SSH connection manager and terminal UI for humans and AI agents"
  homepage "https://github.com/malkafen/sx"
  version "0.45.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.45.1/sx_darwin_arm64.tar.gz"
      sha256 "8c969b2b50c2934511ce90a217cc75d00460b2037f5c23e08498be7d88d5b24f"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.45.1/sx_darwin_amd64.tar.gz"
      sha256 "69b771d8dc2ddde64603466669ed928ec8d51dda14a18a33238cdc0f18339093"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/malkafen/sx/releases/download/v0.45.1/sx_linux_arm64.tar.gz"
      sha256 "1aa51b06199e4d8446f8ad1b1013a9a58defd2625d303e5c1dc75b927b1a9585"
    end
    on_intel do
      url "https://github.com/malkafen/sx/releases/download/v0.45.1/sx_linux_amd64.tar.gz"
      sha256 "999128abc200db01c66a563e4ba155f4faec0233379e6147996551cca60cdc5d"
    end
  end

  def install
    bin.install "sx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sx --version")
  end
end
