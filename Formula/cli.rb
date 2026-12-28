class Cli < Formula
  desc "200stack の CLI"
  homepage "https://www.200stack.com/ai/"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/anytools-app/homebrew-200stack/releases/download/stack200-cli-v0.8.0/stack200-cli-aarch64-apple-darwin.tar.xz"
      sha256 "cb973ff78caed043c97eb951ab8809d78cb1913e40b808d916c27f6491831f59"
    end
    if Hardware::CPU.intel?
      url "https://github.com/anytools-app/homebrew-200stack/releases/download/stack200-cli-v0.8.0/stack200-cli-x86_64-apple-darwin.tar.xz"
      sha256 "7ce0dcf0eecb48210a477f9038a813e48dd4a529e82249e4143d36094eee646a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/anytools-app/homebrew-200stack/releases/download/stack200-cli-v0.8.0/stack200-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "65adecd5add359bfae7071d9dbbf9b26d9e33343d1a16bae374a1b086769804a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/anytools-app/homebrew-200stack/releases/download/stack200-cli-v0.8.0/stack200-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "97488dc913cdaaa07cc6f568f45537c0461744dbda7d708cdb612591d579fefb"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "200stack"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "200stack"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "200stack"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "200stack"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/200stack --version")
  end
end
