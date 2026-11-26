class Treecut < Formula
  desc "Local-first AST, SQLite-cached, and Git-diff context slicer for AI coding agents"
  homepage "https://github.com/bigwalkdoe/treecut"
  version "0.4.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.4/treecut-aarch64-apple-darwin.tar.xz"
      sha256 "d4fc042af7ec4f571e6100001cdda998742f677f640c4331b2ae29eabf7506d6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.4/treecut-x86_64-apple-darwin.tar.xz"
      sha256 "3117ef8c959dd8731415e9a22d73d663750ad03d9a0052a94a0c179056219dd5"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.4/treecut-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "cdf6aec79b7f25a188ff0f81b1ef5fff64fc6ca6cf0ffcc856400d9aeb97f8a9"
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-pc-windows-gnu":    {},
    "x86_64-unknown-linux-gnu": {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "treecut"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "treecut"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "treecut"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
