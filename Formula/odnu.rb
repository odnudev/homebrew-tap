class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.28.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.28.1/odnu-macos-arm64"
      sha256 "95d8a0eeff48d30f2dffaa125c88a10c458d7fb3883096a348f53761295e36bc"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.28.1/odnu-macos-x86_64"
      sha256 "853f4fcf8ffb1baccde524bc3dfe80e44e8ab697fa82cdeac1be515dc4cd9ced"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.28.1/odnu-linux-x86_64"
    sha256 "6dc5f1dd5acd97b1ab3039220bbfc0f77734879dbcc6da61c6f914aff13e6a44"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
