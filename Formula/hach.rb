class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.37/hach_0.1.37_darwin_arm64.tar.gz"
      sha256 "ca759741bded50e0ff8ca35341e84b897a97223dbabafdff441759080a2dcbd8"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.37/hach_0.1.37_darwin_amd64.tar.gz"
      sha256 "b1d90a5d6bc813984f341545472b76ded49f32a983e91cabd288f54498da60ec"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.37/hach_0.1.37_linux_amd64.tar.gz"
    sha256 "ce39a1d0a59ed28b0566bd4dabced7b9192e3b66b944b35fbcf42fc534038cc4"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.37", shell_output("#{bin}/hach --version")
  end
end
