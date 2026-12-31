class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.33.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.33.0/odnu-macos-arm64"
      sha256 "dc242e247e33918973f9801a12cc9faeb8e5b2989b1d2feb04f4cad9a85aaa59"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.33.0/odnu-macos-x86_64"
      sha256 "057f53aa8f88e8d966806556031436532d5b8a0fdc9d317731d892101645f10f"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.33.0/odnu-linux-x86_64"
    sha256 "418a5a152130d5a393aa4a99b8c8e732a7fcd6ea5d4a259fa606c4c5cd18f3f9"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
