class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.34/hach_0.1.34_darwin_arm64.tar.gz"
      sha256 "9e2ca1aa277a8fce8e1248abe5eea88780ae490808f52d9f40f424f93ccf2aeb"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.34/hach_0.1.34_darwin_amd64.tar.gz"
      sha256 "4c8f124bd108e4fb5034a49239f91fcaf3e257728f0a12006d36c7d622618076"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.34/hach_0.1.34_linux_amd64.tar.gz"
    sha256 "d3868b81e0eab21f645245ebe5d930b518bd1a594e9eef5711d24fe7d2548530"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.34", shell_output("#{bin}/hach --version")
  end
end
