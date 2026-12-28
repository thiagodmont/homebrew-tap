# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.32.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.32.1/towerline-0.32.1-darwin-arm64.tar.gz"
      sha256 "ee1522cf229c6dd5eda89e885e777d57bcee6a3b05fc7aa0db1c3510237819ab"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.32.1/towerline-0.32.1-darwin-x64.tar.gz"
      sha256 "a20555f2e599fd3640e5a6b3d04dba6156b0a9a35a450e6c2d789b69b7b73cbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.32.1/towerline-0.32.1-linux-arm64.tar.gz"
      sha256 "5899e7567b583697c21bb1f71b772abf55b5c52c51b757eb0ccaabd8db9b0a4d"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.32.1/towerline-0.32.1-linux-x64.tar.gz"
      sha256 "953c52d76a8270e6756806b928595a62e09938c95c420634c0e04a683b2141e7"
    end
  end

  def install
    bin.install "towerline"
    # The menu bar icon's helper (`towerline menu`) and the service's launcher (`towerline agent install`), off the PATH.
    libexec.install "towerline-menubar", "towerline-launcher" if OS.mac?
  end

  def caveats
    <<~EOS
      The agent starts on demand. To keep it running as a launchd service (macOS):
        towerline agent install
      Installed before 0.29.0? Run that again, once: macOS then stops asking about Documents at each upgrade.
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
