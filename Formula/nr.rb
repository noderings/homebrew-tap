class Nr < Formula
  desc "NodeRings provider CLI: register and manage the agent that connects a hypervisor to the marketplace"
  homepage "https://docs.noderings.com/docs/cli"
  version "1.0.21"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/noderings/cli/releases/download/v1.0.21/nr_1.0.21_darwin_arm64.tar.gz"
      sha256 "abb764b84bfef56d55d7602b2390315d704e1e15a932d41461da75f12f7c32fc"
    else
      url "https://github.com/noderings/cli/releases/download/v1.0.21/nr_1.0.21_darwin_amd64.tar.gz"
      sha256 "c3983044d0905b965cf261b3700d0c308a782373769d9b712d75a06e783b39be"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/noderings/cli/releases/download/v1.0.21/nr_1.0.21_linux_arm64.tar.gz"
      sha256 "afd2ba88c61c4f7536a8c12bfd8e0f2169c63fe98ed98475a72d00262b4e6bbe"
    else
      url "https://github.com/noderings/cli/releases/download/v1.0.21/nr_1.0.21_linux_amd64.tar.gz"
      sha256 "08874322c964e765581962cb778b3e1a9006476621486650ac111363dcdbd9f5"
    end
  end

  def install
    bin.install "nr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nr version")
  end
end
