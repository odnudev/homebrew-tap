class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.26.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.26.0/odnu-macos-arm64"
      sha256 "a4a4ff5268825edf848525b10861a0a41b8626a5628761e218a02168e592f24f"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.26.0/odnu-macos-x86_64"
      sha256 "093ad4ee6f180c4c9ba174535dc054040946c111819a1ae44f27fecc1d0a10fe"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.26.0/odnu-linux-x86_64"
    sha256 "a042b49d9b58a6af38e3d7f9a825b957852c8b7efa100533e13406110e0052ad"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
