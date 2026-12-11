class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.21.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.21.0/odnu-macos-arm64"
      sha256 "e5e9676cc31a794cf11fac176e63d8a9bfa46408176ea83b52eed1c2155ac9f8"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.21.0/odnu-macos-x86_64"
      sha256 "37e94638897b7946bb5b8725d1c606ac85ace91896a66ac1a092885a17629f24"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.21.0/odnu-linux-x86_64"
    sha256 "3610cfbcdf43489d65898a955e395961614171615ea48a0e84c684baff52e5af"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
