class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.31.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.31.0/odnu-macos-arm64"
      sha256 "9b858a9516d58915fd3e76df2bdaf4ef6e15b49ce5c026764943f0ee0836ace0"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.31.0/odnu-macos-x86_64"
      sha256 "8a77df6ebc0438a2725793dc36f3ab48a51456968de31fdc184b54083ed7d99b"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.31.0/odnu-linux-x86_64"
    sha256 "57e79c77b5fa2a95955f628b3b1345afc1aeca77884239271ab3a3efa1551ebd"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
