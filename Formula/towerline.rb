# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.23.0/towerline-0.23.0-darwin-arm64.tar.gz"
      sha256 "77e8f5864897deba9472c6457c9692002ef3d2ca71f134b77a43a7333d00775f"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.23.0/towerline-0.23.0-darwin-x64.tar.gz"
      sha256 "71d7bd8e4e4788600f5eabe5fcbffc518b1905fe93429c68a853deb8e67d4896"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.23.0/towerline-0.23.0-linux-arm64.tar.gz"
      sha256 "6736c0cbdc5d383a6aa4b4940b7dbde26fe55c84a2978f15120129406cb4c441"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.23.0/towerline-0.23.0-linux-x64.tar.gz"
      sha256 "906e8da799c3fa0c0da4d8ba7249447815757d811e7a733b5f5c4d6efd5f5efc"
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
