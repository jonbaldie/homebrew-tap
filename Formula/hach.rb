class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.45/hach_0.1.45_darwin_arm64.tar.gz"
      sha256 "60f1c4e8259159e647a24dc140f54f149be6e5c52a4df9862bb71007589bf707"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.45/hach_0.1.45_darwin_amd64.tar.gz"
      sha256 "a6784b8bbc2dad5a31922765ff74f17d5ee149eca1027ff798832b39994610f2"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.45/hach_0.1.45_linux_amd64.tar.gz"
    sha256 "7e3b7fe65392ada58598d453a699d40c7bc0a73d90959ff0c2f802bb4d035ef7"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.45", shell_output("#{bin}/hach --version")
  end
end
