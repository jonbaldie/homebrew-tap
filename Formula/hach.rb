class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.24/hach_0.1.24_darwin_arm64.tar.gz"
      sha256 "5b732acbb8bbc2a1dd39eb1e27feb4cc96b85af6529e6727dd5b2ff81252d46e"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.24/hach_0.1.24_darwin_amd64.tar.gz"
      sha256 "5a3dd0d69c6de65f16a224d2805d4ae04c4f80398285d327a58fa6ed24a22605"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.24/hach_0.1.24_linux_amd64.tar.gz"
    sha256 "443da4033530471bbe912b2fecd8045871ebbcf8d8ad6e2423b2932ad448bce6"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.24", shell_output("#{bin}/hach --version")
  end
end
