class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  url "https://github.com/odnudev/odnu/releases/download/v0.17.1/odnu-linux-x86_64"
  version "0.17.1"
  sha256 "36619ee349a6e45bf67f0ca4cbbc2fb693223942a7f2595d5d84298743c727f5"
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
