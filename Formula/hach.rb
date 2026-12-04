class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.28/hach_0.1.28_darwin_arm64.tar.gz"
      sha256 "06e97f1475967d97776830961f0b6ee17fbcea85fc9e1ef91362ecb2ef58abc8"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.28/hach_0.1.28_darwin_amd64.tar.gz"
      sha256 "af563d9ef672ab4932e754359f69fb441db421f54177b7090a06ec03a1f937a8"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.28/hach_0.1.28_linux_amd64.tar.gz"
    sha256 "42474b7dd192a9db60f1f2491f9be6f86924683b5046101a77deca4c54f3250f"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.28", shell_output("#{bin}/hach --version")
  end
end
