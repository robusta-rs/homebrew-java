# Installs the `robusta` executable of one release. The release fills in its
# download URL, version and checksums, and pushes the result to the
# robusta-rs/homebrew-java tap.
class Robusta < Formula
  desc "Fast, Rust-native Java formatter and linter"
  homepage "https://robusta.rs"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/robusta-rs/robusta/releases/download/v0.2.0/robusta-aarch64-apple-darwin"
      sha256 "61dcdb237d5a75b893624e2958e826f9914c4be0c42b47b16465cb62a927fe38"
    end
    on_intel do
      url "https://github.com/robusta-rs/robusta/releases/download/v0.2.0/robusta-x86_64-apple-darwin"
      sha256 "ebdf62637c7561faad6cb8e204333922b443f5475f5ede34e599a6a44b1fab59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/robusta-rs/robusta/releases/download/v0.2.0/robusta-aarch64-unknown-linux-musl"
      sha256 "7e738d2c8efc1d0c90e7b5f51c4dff6a92c36e7f9dd47770c96585543f3c6f32"
    end
    on_intel do
      url "https://github.com/robusta-rs/robusta/releases/download/v0.2.0/robusta-x86_64-unknown-linux-musl"
      sha256 "bc5ee840c1e86c42473b0341e5c6cbafa28681ce44418481307a760c17290e7d"
    end
  end

  def install
    bin.install Dir["robusta-*"].first => "robusta"
  end

  test do
    assert_equal "Version: #{version}", shell_output("#{bin}/robusta --version").strip
  end
end
