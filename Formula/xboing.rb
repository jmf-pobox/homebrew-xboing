# typed: true
# frozen_string_literal: true

# Homebrew formula for XBoing (macOS / Linux brew).
#
# Build + install only.  The brew install provides the game and the
# per-user (personal) high-score table, which the game writes under the
# user's XDG data dir at runtime — no install-time provisioning needed.
#
# There is intentionally NO shared/global leaderboard on this channel:
# the cross-user "machine" board ships only via the Debian .deb (setgid
# games + /var/games), and cross-machine standings are a future API
# leaderboard.  Homebrew sandboxes post_install and cannot provision
# shared state outside its prefix anyway.
class Xboing < Formula
  desc "Classic breakout-style arcade game (1993, modernized for SDL2)"
  homepage "https://github.com/jmf-pobox/xboing-c"
  url "https://github.com/jmf-pobox/xboing-c/archive/refs/tags/v2.5.3.tar.gz"
  sha256 "27ab79228446344a2a50beccfe2ee5e0409c374d63a9cf44f04e61f5da25f62b"
  license "MIT"

  # Prebuilt bottles built + verified by release.yml on the v2.5.3 tag
  # (macOS arm64, Linux x86_64/aarch64). Unbottled platforms fall back to
  # the source build below automatically.
  bottle do
    root_url "https://github.com/jmf-pobox/xboing-c/releases/download/v2.5.3"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_golden_gate: "c5f26bdc134c9aab3e155d9c58199e9163a33de01c43952ad98baca7d78fd839"
    sha256 cellar: "/home/linuxbrew/.linuxbrew/Cellar", arm64_linux: "7dc3ffb31d910141e674e61137acdee0fc74c338038ac1c1a2415b2b05bd38e9"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_sequoia: "2195768e46418097e319c77f7a6b7bbf66a8febe6299cc295dd9a772379d9602"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_tahoe: "7272bfa4fc8645cf21e4de3f79a5bc7fb3731cffbe99f1f3c20c3232cf6dada2"
    sha256 cellar: "/home/linuxbrew/.linuxbrew/Cellar", x86_64_linux: "02f105763e8eea1e6089772f943763f91efbdd66b67d0afff21eb626858bc052"
  end

  head "https://github.com/jmf-pobox/xboing-c.git", branch: "master"

  depends_on "cmake" => :build
  depends_on "pkg-config" => :build
  depends_on "sdl2-compat"
  depends_on "sdl2_image"
  depends_on "sdl2_mixer"
  depends_on "sdl2_ttf"

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match "xboing #{version}", shell_output("#{bin}/xboing -version")
  end
end
