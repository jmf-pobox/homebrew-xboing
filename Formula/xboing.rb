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
  url "https://github.com/jmf-pobox/xboing-c/archive/refs/tags/v2.5.2.tar.gz"
  sha256 "0ff9c22c1e36813287349c3cb0a87c0cc35def18c534b4638e793b47bec5f032"
  license "MIT"

  # Prebuilt bottles built + verified by release.yml on the v2.5.2 tag
  # (macOS arm64, Linux x86_64/aarch64). Unbottled platforms fall back to
  # the source build below automatically.
  bottle do
    root_url "https://github.com/jmf-pobox/xboing-c/releases/download/v2.5.2"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_golden_gate: "5043f99267520f96429d927d5c3270d3bcddf1de50217bb3ad4ed96bd1a017ab"
    sha256 cellar: "/home/linuxbrew/.linuxbrew/Cellar", arm64_linux: "d2f26737a319c0f41cc004c95c83c878148c22a34b7e014c5c04a9c40a254d77"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_sequoia: "3673fafff214bb6896f048d55a84a5047b716d5d99e219700c793980f94b17f1"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_tahoe: "fab1cb9d460594164fecce77dc83ac993f91bceb0204553ad358c7a261d0b85d"
    sha256 cellar: "/home/linuxbrew/.linuxbrew/Cellar", x86_64_linux: "f8dfe941605c0b68d85d25d4016b02659beef89d2976c0538fb6693ff1f79ca7"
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
