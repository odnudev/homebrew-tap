class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.25.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.25.0/odnu-macos-arm64"
      sha256 "f16dc608c772a2b453d3b09ba1c06954d734b8971f0d4b91c4e5b559232b409b"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.25.0/odnu-macos-x86_64"
      sha256 "61c6802434333049480549d111c6d7f285e75bc82abc6449756fc34c5fb7fb25"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.25.0/odnu-linux-x86_64"
    sha256 "64ee280ae20912c97862c22a18f93c00d96d2bd7b75912b38334955df6d0dc93"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
