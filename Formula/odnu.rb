class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.27.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.27.0/odnu-macos-arm64"
      sha256 "2aa0b761f1459921847a7068358f646ab535d138cce830fef5b33df1b394b08a"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.27.0/odnu-macos-x86_64"
      sha256 "b1f8a15de2014f274700f93da9d2be06dcabdb84a9368c12c39ee53092233dde"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.27.0/odnu-linux-x86_64"
    sha256 "ae695e84ac1ecba554f433c3b28a9e3228e585212e8f2c40a9cd3e3b9ab07cda"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
