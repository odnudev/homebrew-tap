class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.32.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.32.0/odnu-macos-arm64"
      sha256 "5b0866e41c289b1e6e513c0911421cb080a1e0ef8c73577ab1ff54b6dd6fe6ba"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.32.0/odnu-macos-x86_64"
      sha256 "ca757c9fb8387ba9b6dceceafbe65cd47dd01312834db27469d5e19ab9b64f09"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.32.0/odnu-linux-x86_64"
    sha256 "31f99c3ea927cf2ac5d73a3a1451ceb4edc1445b7ca304ecb01959fed1a6137a"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
