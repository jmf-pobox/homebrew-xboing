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
  url "https://github.com/jmf-pobox/xboing-c/archive/refs/tags/v1.0.13.tar.gz"
  sha256 "393c9ac4b6445447d3db92ec05a9593f26155f534bd3a76fdaf01610535fe4c4"
  license "MIT"

  # Prebuilt bottles built + verified by release.yml on the v1.0.13 tag
  # (macOS arm64, Linux x86_64/aarch64). Unbottled platforms fall back to
  # the source build below automatically.
  bottle do
    root_url "https://github.com/jmf-pobox/xboing-c/releases/download/v1.0.13"
    sha256 cellar: "/home/linuxbrew/.linuxbrew/Cellar", arm64_linux: "a08268c5eb00c04ad52a1bcad97935b40e55796161a656320925b7cfc855731c"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_tahoe: "f703a9f6bd47169c314ba724f8d5e40a4e5da69efc20dabee26bcda015bb0ae8"
    sha256 cellar: "/home/linuxbrew/.linuxbrew/Cellar", x86_64_linux: "92f70257bb93820b763773e90d442353ecb0c310a2a63e682f7becc32b545cc3"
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
