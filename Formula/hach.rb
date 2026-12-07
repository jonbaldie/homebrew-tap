class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.39/hach_0.1.39_darwin_arm64.tar.gz"
      sha256 "a6c1bd15f9c2d96cea03b39cc67cc3c34b1f0144fcf751bd0fcf5b762c077a99"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.39/hach_0.1.39_darwin_amd64.tar.gz"
      sha256 "ec91b4a7b15a31cede0cff90aa04a284a8f1c6a593b5ed86d933ef1772688ec7"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.39/hach_0.1.39_linux_amd64.tar.gz"
    sha256 "944ce6a706f212a27864af12d790a2395b4bd0cb3716bbffcd1c4091355bf7cc"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.39", shell_output("#{bin}/hach --version")
  end
end
