class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  url "https://github.com/odnudev/odnu/releases/download/v0.14.0/odnu-linux-x86_64"
  version "0.14.0"
  sha256 "8c2cf30b004c8d793c67148f22c6b8aaf09cd334a356987bc62c1e5813283008"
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
