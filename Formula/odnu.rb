class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.19.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.19.0/odnu-macos-arm64"
      sha256 "ac17ad6979c3e517f3aeb7307397606602bdb065f103ab2450c279628a17db9c"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.19.0/odnu-macos-x86_64"
      sha256 "38c643dc4021622b8a3c2d060b1e196add2f0b28cb981a0cd2632442b9a7024f"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.19.0/odnu-linux-x86_64"
    sha256 "314d1f73dfdc9d8eff47c7832cab5405a6e8851ba9dbfce71f4eb300bffc860f"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
