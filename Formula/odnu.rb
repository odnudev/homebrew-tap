class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  url "https://github.com/odnudev/odnu/releases/download/v0.13.0/odnu-linux-x86_64"
  version "0.13.0"
  sha256 "be4453d2616b15d8fa3d6239e25286fb7727634e5fd1e4c4c8194ff3d0663fdf"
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
