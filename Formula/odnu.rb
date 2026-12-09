class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.18.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.18.0/odnu-macos-arm64"
      sha256 "f30f10edba094087e055996ec71b76742b8725cfa7168627bd5eac81b72e8484"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.18.0/odnu-macos-x86_64"
      sha256 "41fa13014d8f9c3eacec75714a68fa84bac4801c87e705bd26de03d271f692c7"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.18.0/odnu-linux-x86_64"
    sha256 "ce18b7223616cacdfca199a83d602b8029b897874fb153267d95aa35fdfaa684"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
