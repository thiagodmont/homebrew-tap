# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.22.0/towerline-0.22.0-darwin-arm64.tar.gz"
      sha256 "1fc42ad0d138ed1ed933273e7d2990605897e828077f58fcc1b7bb856cf4d038"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.22.0/towerline-0.22.0-darwin-x64.tar.gz"
      sha256 "a614464a5ffc7eb91988ca8adab2e42986418b8960a8501c60a03e3b97750fd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.22.0/towerline-0.22.0-linux-arm64.tar.gz"
      sha256 "282f015bbdef60164427676ca9f8d7dd73ac49171281486b82d367d904ecd843"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.22.0/towerline-0.22.0-linux-x64.tar.gz"
      sha256 "9ed520b1690316741706e8a5953dca0a02d01998dcc0f5bbc07d6abba894d145"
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
