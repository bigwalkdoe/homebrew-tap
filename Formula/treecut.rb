class Treecut < Formula
  desc "Local-first AST, SQLite-cached, and Git-diff context slicer for AI coding agents"
  homepage "https://github.com/bigwalkdoe/treecut"
  version "0.4.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.3/treecut-aarch64-apple-darwin.tar.xz"
      sha256 "879909fd95dcbe34670321944906c96930ccc08f77f9a9c58ffa9d94ed2770de"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.3/treecut-x86_64-apple-darwin.tar.xz"
      sha256 "29d79cc630e5b08eac05c80ca9d7718497b29285f124648c8f29fffb823b8591"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.3/treecut-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "2e5d863edb4fbaa68562302f6218e25861402e25fa725a1b9f9acf05fce01ea8"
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
