class Treecut < Formula
  desc "AST & call-graph context slicer for AI coding agents"
  homepage "https://github.com/bigwalkdoe/treecut"
  version "0.4.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.1/treecut-aarch64-apple-darwin.tar.gz"
      sha256 "00b3a7190c1248a2124664725711575c5e3097deeb948fbc99f81943dccb0cfd"
    else
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.1/treecut-x86_64-apple-darwin.tar.gz"
      sha256 "d7ec371006f33f1afcfa74d8024002d0d05d0e4b481cc4609b2015255fe1eaca"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.1/treecut-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23e53dc6543047b5f8b65c1bbb2ca11ece254ecbb05a7381cf1edb5f8b8c5c12"
    end
  end

  def install
    bin.install "treecut"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/treecut --version")
  end
end
