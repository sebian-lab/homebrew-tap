class Bastion < Formula
  desc "Zero-config, cross-platform AppSec & Code Quality CLI (SAST, DAST, SCA, Secrets & Health)"
  homepage "https://github.com/sebian-lab/bastion"
  version "3.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sebian-lab/bastion/releases/download/v3.0.1/bastion-darwin-arm64"
      sha256 "30ba29c281a600510155e10990893f89be6ecc993499b24ced92bd5241934c90"
    end
    on_intel do
      url "https://github.com/sebian-lab/bastion/releases/download/v3.0.1/bastion-darwin-amd64"
      sha256 "e861907ad39e0c40d2382b22a63ed28e54f59379b17cee125a8265898cba0c1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sebian-lab/bastion/releases/download/v3.0.1/bastion-linux-arm64"
      sha256 "cd08d9ed1866571a70e1f3183bfb068b61d9bc8451dd86eec1dfed4899ab4f00"
    end
    on_intel do
      url "https://github.com/sebian-lab/bastion/releases/download/v3.0.1/bastion-linux-amd64"
      sha256 "e12c8a09f8788168c11439a833ea468622376944626720e821b146562ca70231"
    end
  end

  def install
    bin.install Dir["bastion-*"].first => "bastion"
  end

  test do
    assert_match "Bastion", shell_output("#{bin}/bastion --list-engines")
  end
end