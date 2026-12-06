class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.32/hach_0.1.32_darwin_arm64.tar.gz"
      sha256 "1879b6f64813dcdffeea723cbd9f4b6cd311d58c5e6f026890ce3443bcc457ea"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.32/hach_0.1.32_darwin_amd64.tar.gz"
      sha256 "9fe554a542ae47c4c953e6dd3fc25e9f9a5fdda8177cdb64764e6eef32715953"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.32/hach_0.1.32_linux_amd64.tar.gz"
    sha256 "fc8f127eb8c227e3c22bab5539288182e7ccec2e092534160203ac5e6fb800fd"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.32", shell_output("#{bin}/hach --version")
  end
end
