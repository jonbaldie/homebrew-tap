class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.33/hach_0.1.33_darwin_arm64.tar.gz"
      sha256 "1faff268a430182e553b28c90e307c34ac90db13bab48fc8a1863554fff2999f"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.33/hach_0.1.33_darwin_amd64.tar.gz"
      sha256 "dd39f0beeba70c165af6023ac9c7f9cb7f7be4fc73b7660429e6f88bc568affb"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.33/hach_0.1.33_linux_amd64.tar.gz"
    sha256 "7a18b9ae7f507098cf5e02f44edf81035d8fe9bf2537cbaa5bf9a613a3e7a322"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.33", shell_output("#{bin}/hach --version")
  end
end
