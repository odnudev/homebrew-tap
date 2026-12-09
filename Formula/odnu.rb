class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.18.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.18.1/odnu-macos-arm64"
      sha256 "ade05f14d3a8533a0f5094700bff6bf03368d931a630c449ea54a7866b6aa9fd"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.18.1/odnu-macos-x86_64"
      sha256 "3d7e80d3c3150291811675754e18ea36b0a8220daa6a609a3bc06fc0377880d9"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.18.1/odnu-linux-x86_64"
    sha256 "ca5507a10d6eca03270bafc30e5241d82d0ce22640e44afff5aab38bdea107aa"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
