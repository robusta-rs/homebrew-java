# Installs the `robusta` executable of one release. The release fills in its
# download URL, version and checksums, and pushes the result to the
# robusta-rs/homebrew-java tap.
class Robusta < Formula
  desc "Fast, Rust-native Java formatter and linter"
  homepage "https://robusta.rs"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/robusta-rs/robusta/releases/download/robusta_v0.3.0/robusta-aarch64-apple-darwin"
      sha256 "38d9b70b1284383a82c551f4a5567c439e5646dad090fb81cc5dbcf7ea08b42a"
    end
    on_intel do
      url "https://github.com/robusta-rs/robusta/releases/download/robusta_v0.3.0/robusta-x86_64-apple-darwin"
      sha256 "3a44323a06f305b422a5f684bc37fe0d2f2d22685f62cd0e5d28bf5c028155f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/robusta-rs/robusta/releases/download/robusta_v0.3.0/robusta-aarch64-unknown-linux-musl"
      sha256 "7254b4870fd7db9fbeb7c79b0b90aff89f78d572bedaed6e441a209a4ea59940"
    end
    on_intel do
      url "https://github.com/robusta-rs/robusta/releases/download/robusta_v0.3.0/robusta-x86_64-unknown-linux-musl"
      sha256 "0b43f5b193995d1fc29493340a78fbd9362bb98be0bbd5c9996c4a3fa75aefb7"
    end
  end

  def install
    bin.install Dir["robusta-*"].first => "robusta"
  end

  test do
    assert_equal "Version: #{version}", shell_output("#{bin}/robusta --version").strip
  end
end
