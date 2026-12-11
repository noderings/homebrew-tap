class Nr < Formula
  desc "NodeRings provider CLI: register and manage the agent that connects a hypervisor to the marketplace"
  homepage "https://docs.noderings.com/docs/cli"
  version "1.0.22"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/noderings/cli/releases/download/v1.0.22/nr_1.0.22_darwin_arm64.tar.gz"
      sha256 "c1f6e09dc8e7585f4132c7ae6c7ef55577a6a7055763121526a995fa32cf986d"
    else
      url "https://github.com/noderings/cli/releases/download/v1.0.22/nr_1.0.22_darwin_amd64.tar.gz"
      sha256 "fbd749af9179816c631798a783fd35e632ad0d76e2a4ac8bbb50b29e349834ab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/noderings/cli/releases/download/v1.0.22/nr_1.0.22_linux_arm64.tar.gz"
      sha256 "45636a3d93982fa5ab32c43cb233b5600c25dba1f2d10991aeb9bedfac6ddfce"
    else
      url "https://github.com/noderings/cli/releases/download/v1.0.22/nr_1.0.22_linux_amd64.tar.gz"
      sha256 "2cf1f50f8c582d4250154632cbf84671731e0c9b9e59ec25f9b14cdc8cae72c1"
    end
  end

  def install
    bin.install "nr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nr version")
  end
end
