class Treecut < Formula
  desc "Local-first AST, SQLite-cached, and Git-diff context slicer for AI coding agents"
  homepage "https://github.com/bigwalkdoe/treecut"
  version "0.4.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.2/treecut-aarch64-apple-darwin.tar.xz"
      sha256 "019bba2bbbd2318d88aaabde9941e14d9d71271d147abb85448db333c738cfd2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.2/treecut-x86_64-apple-darwin.tar.xz"
      sha256 "a3da2bf01973074d29378b85f703a94e8e9717a74871cda5a7dbcafe57c879d7"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.2/treecut-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3970a183b2759b216277ae4e07dab5ebb48d62a1ff3d23464e292213c84adf8e"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
