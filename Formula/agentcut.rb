class Agentcut < Formula
  desc "One-command installer and shared setup for treecut and logcut"
  homepage "https://github.com/bigwalkdoe/agentcut"
  version "0.1.0"
  url "https://github.com/bigwalkdoe/agentcut/releases/download/v0.1.0/agentcut-v0.1.0.tar.gz"
  # Replace PLACEHOLDER with the SHA-256 of the v0.1.0 tarball at release time.
  sha256 "PLACEHOLDER"
  license any_of: ["MIT", "Apache-2.0"]
  depends_on "bigwalkdoe/tap/treecut"
  depends_on "bigwalkdoe/tap/logcut"

  def install
    bin.install "cut-setup"
  end
end
