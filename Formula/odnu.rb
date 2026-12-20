class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.24.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.24.0/odnu-macos-arm64"
      sha256 "00c22855a1823fb224acd0f3dca9fd49d06f259c2416768392d0cb57632e597e"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.24.0/odnu-macos-x86_64"
      sha256 "e3749c66ba34596948b9c8759264b82fabce8bce0aec5be2519ee1a668c302ae"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.24.0/odnu-linux-x86_64"
    sha256 "bd1de1fb9e28ba856399db9c83a196b9a3798cddd2c88a1ff8b7d538cb44b64f"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
