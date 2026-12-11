class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.20.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.20.0/odnu-macos-arm64"
      sha256 "11b55bb15b2569b5a5609ff661af890aa15ce5801edabb96f3f3122caa6cff50"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.20.0/odnu-macos-x86_64"
      sha256 "c81b708d94e29f928bfc084bf9cace9eaf4d87aa8c5e1ffa054788a976e0fd24"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.20.0/odnu-linux-x86_64"
    sha256 "36c246899ff5e87684b14eefb47fd23748cd1ae25e1c3703cdabb062c057d1b1"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
