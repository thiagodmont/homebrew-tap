# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.10.0/towerline-0.10.0-darwin-arm64.tar.gz"
      sha256 "576d4dcb5e5352f07a2d7ce9867d65c6fa3ec35bdcfedcfad61b536acfe28a7f"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.10.0/towerline-0.10.0-darwin-x64.tar.gz"
      sha256 "affe92289b52823d1d6002d6a6fdba194439701476232a27d2dc109de2beca71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.10.0/towerline-0.10.0-linux-arm64.tar.gz"
      sha256 "0800f37f3d9081d18436450cc3ed1990c3f0e116decaa44c52722ba078c6dc6b"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.10.0/towerline-0.10.0-linux-x64.tar.gz"
      sha256 "aaa60582ce7afcf6afe1680227c5d93f397bedf256e0259f27d6236090ad0472"
    end
  end

  def install
    bin.install "towerline"
    # The menu bar icon's helper (`towerline menu`), off the PATH.
    libexec.install "towerline-menubar" if OS.mac?
  end

  def caveats
    <<~EOS
      The agent starts on demand. To keep it running as a launchd service (macOS):
        towerline agent install
      After an upgrade the agent restarts into the new version once nothing runs or waits.
      One from 0.1.0 doesn't: once `towerline ls` shows nothing, run `towerline agent install`
      again if you installed it with 0.1.0, else `towerline agent restart`.
      To see what runs and waits in the menu bar (macOS): towerline menu
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/towerline --version").strip
    assert_match "no agent runs", shell_output("TOWERLINE_HOME=#{testpath}/tl #{bin}/towerline ls")
  end
end
