# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.35.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.35.0/towerline-0.35.0-darwin-arm64.tar.gz"
      sha256 "e1848d6ae9754d9efd003d86db6a7214d5521693248953d2f7f58a72b3e5bce0"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.35.0/towerline-0.35.0-darwin-x64.tar.gz"
      sha256 "d63494db3f6f383b49ea61ae5db8ed805a2550d9cdd9adbb15072c23a27c011d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.35.0/towerline-0.35.0-linux-arm64.tar.gz"
      sha256 "5b737eb7d1435a7b3aed73849e3e1b8fca7fd5637e835e8b13763b2fe770306d"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.35.0/towerline-0.35.0-linux-x64.tar.gz"
      sha256 "a58e14297e211d6c6a80597beaf4a0be58061cee331c5ce14d49737dc54cc891"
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
