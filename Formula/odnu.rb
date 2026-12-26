class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.28.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.28.0/odnu-macos-arm64"
      sha256 "7bb7d02016dacce50ced93aaef36c756b73a329c65bf943aa7374d1b7f7a5f20"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.28.0/odnu-macos-x86_64"
      sha256 "a8b83535b101762f23b6d2239b799efac76ce5827a7141d46b76c2197aa60d87"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.28.0/odnu-linux-x86_64"
    sha256 "c8b2b0de9004b139d80a03b222b858688b89def881e1ddcb867ac4df12072fe6"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
