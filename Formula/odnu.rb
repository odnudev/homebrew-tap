class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.23.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.23.0/odnu-macos-arm64"
      sha256 "29c981297ff80d4f5b4a8aa94d100672135bd7e1893c84c2022a37e37fb62a60"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.23.0/odnu-macos-x86_64"
      sha256 "7581e3bd3e09661ea41a775daaaa8ada44ac0ee35f3cced17cae18ac63d8a01b"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.23.0/odnu-linux-x86_64"
    sha256 "167fb64d39fcf97b72a42cbcd4016db061ac9f47697cd9a097e1fda31468a908"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
