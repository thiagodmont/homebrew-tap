# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.21.0/towerline-0.21.0-darwin-arm64.tar.gz"
      sha256 "4d8aefc085793229c5f99855bde605d20c2379a61f9e33a695899e705e008041"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.21.0/towerline-0.21.0-darwin-x64.tar.gz"
      sha256 "04bc6dc3b849e7b580128201856ba1629bd0aa070bc157dae1e447a959764685"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.21.0/towerline-0.21.0-linux-arm64.tar.gz"
      sha256 "bdc2ae5d7cfa916a7c07dfbce5f52e1bf3fd559af7c3b47f40bb48c3d7bdc495"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.21.0/towerline-0.21.0-linux-x64.tar.gz"
      sha256 "99c6468808345a77adb4f6c4e7713bf00949902e21aafab2325ab9bf0a014e42"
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
