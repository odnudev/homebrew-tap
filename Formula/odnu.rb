class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  url "https://github.com/odnudev/odnu/releases/download/v0.17.0/odnu-linux-x86_64"
  version "0.17.0"
  sha256 "cedbfffe0c3c0ba9a39fc5b1370397a5bd818a477bce8de34f401d3fb32d0090"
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
