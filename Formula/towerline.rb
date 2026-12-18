# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.17.0/towerline-0.17.0-darwin-arm64.tar.gz"
      sha256 "1623410fd625b7fd6cf223c33af95c56bd2dce3b7ef50d856ffac2471ca5f547"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.17.0/towerline-0.17.0-darwin-x64.tar.gz"
      sha256 "b623b47b1487e6c4c65af69448f41f20cc074dff19da6fde8acfe0d7e942433c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.17.0/towerline-0.17.0-linux-arm64.tar.gz"
      sha256 "a071422c4085344eea426a8506e3415aaf8d771409a5fce0baa037a8d5096feb"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.17.0/towerline-0.17.0-linux-x64.tar.gz"
      sha256 "1fa24c1d8cc1f346ede56107d37a86e4ebd0ec1720e5c8c5384c9eb7783aacff"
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
