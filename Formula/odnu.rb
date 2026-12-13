class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.22.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.22.0/odnu-macos-arm64"
      sha256 "59825dbecb1c0cbfd9169abb77ba129aa1b60c9d7d0e51fc0074ceeeab8bfdf0"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.22.0/odnu-macos-x86_64"
      sha256 "a56a2411425c976256a21404a830171530594d0924574e904554904dfbbd6863"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.22.0/odnu-linux-x86_64"
    sha256 "1220f124c679ed62a170135001a58b99662b14a0693b9149e9c25318505aee8f"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
