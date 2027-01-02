class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.34.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.34.0/odnu-macos-arm64"
      sha256 "9fe8283d61dc007a1df5d2641b916f9db63e48653a8bd03b9ce7758dd5baf034"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.34.0/odnu-macos-x86_64"
      sha256 "8feda4f92ff9eb3333996934a61ffc924c81a77ba6b939653ae048aa5bf74251"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.34.0/odnu-linux-x86_64"
    sha256 "fde45aee94bf5ed3b09c3718dec73aa1a8538719f8a60b0a2c49fadc358590dc"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
