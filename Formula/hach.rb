class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.25/hach_0.1.25_darwin_arm64.tar.gz"
      sha256 "fdd6bfdacb25136a7b93fec154e9b193a5acd0cf5b1be1d997bb833cedb728a8"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.25/hach_0.1.25_darwin_amd64.tar.gz"
      sha256 "390a3e0e2793a3d4dc263d3ff7ec08b10899eb45eea041b208944c5f079ecce2"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.25/hach_0.1.25_linux_amd64.tar.gz"
    sha256 "b4b8965418cf25bd9b6281144286516ce78ef997c383a21e8178d5b191995a86"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.25", shell_output("#{bin}/hach --version")
  end
end
