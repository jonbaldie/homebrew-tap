class Hach < Formula
  desc "Minimalist, principled agentic coding harness in Haskell"
  homepage "https://github.com/jonbaldie/hach"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.30/hach_0.1.30_darwin_arm64.tar.gz"
      sha256 "a6d3d9310b286994cecfa71dd0ac585ec2898db55246795aac15b5bbda446b24"
    end

    on_intel do
      url "https://github.com/jonbaldie/hach/releases/download/v0.1.30/hach_0.1.30_darwin_amd64.tar.gz"
      sha256 "7cd509e22376cd4d58461b193964c8218ca5c846dcdf334e63749d867dd7f3b2"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/jonbaldie/hach/releases/download/v0.1.30/hach_0.1.30_linux_amd64.tar.gz"
    sha256 "f45fe95e9e224ece4448800e23b730e7506a181bd73d4cb9baf619d0aa75c0c7"
  end

  def install
    bin.install "hach"
    prefix.install "LICENSE"
  end

  test do
    assert_match "0.1.30", shell_output("#{bin}/hach --version")
  end
end
