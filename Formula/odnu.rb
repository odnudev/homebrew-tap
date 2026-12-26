class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.29.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.29.0/odnu-macos-arm64"
      sha256 "2b578ff0ba46099a0aaae29bbd4784d2ff613d9fe9fce64a584dcf3de513c6ad"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.29.0/odnu-macos-x86_64"
      sha256 "fb7c64f5f7ed1c075a510ced70ee4e2b5fb09340097a4712810d12f969fe29f3"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.29.0/odnu-linux-x86_64"
    sha256 "54ee4c73bfc6d38e8679058a1e0f7350cdc385355ce78f993eff67efe5ef155e"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
