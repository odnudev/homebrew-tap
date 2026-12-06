class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  url "https://github.com/odnudev/odnu/releases/download/v0.15.0/odnu-linux-x86_64"
  version "0.15.0"
  sha256 "7aa136715bf7ce6caf9183b118896015b95af499dd8606991a8d358b5dda6513"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "odnu-linux-x86_64" => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
