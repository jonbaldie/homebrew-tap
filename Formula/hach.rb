class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.36/hach_0.1.36_darwin_arm64.tar.gz"
      sha256 "b691c3ac9df8ab262f8ce7a1bb5b36a78ad500701c8474347f416b9ba2201791"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.36/hach_0.1.36_darwin_amd64.tar.gz"
      sha256 "feb49423aee68d6af8a1c825ca820c2c7fd8b31b63568003a112487d0bbc42c6"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.36/hach_0.1.36_linux_amd64.tar.gz"
    sha256 "c4e33ba7a40ec2124970c3140e3c036566d5cd3a2a8f1fe350aee52e11cfa08e"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.36", shell_output("#{bin}/hach --version")
  end
end
