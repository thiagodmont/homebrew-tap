# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.18.0/towerline-0.18.0-darwin-arm64.tar.gz"
      sha256 "1c701f628478ca49dc347e0a193380f95fe865f9200f3916534d50d7bee5b64c"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.18.0/towerline-0.18.0-darwin-x64.tar.gz"
      sha256 "3f2bbab267af0d7857bb64767d5950c8b6a68aa794109a2283ed547cee179220"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.18.0/towerline-0.18.0-linux-arm64.tar.gz"
      sha256 "463e0566d3cb09ba1cbb10190d342a735ee7f38343b2d097435206a2a32fc92b"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.18.0/towerline-0.18.0-linux-x64.tar.gz"
      sha256 "4a280476468e7c4e619ccdcbc80b186296d202e910013a88b6ea6d8fbe690cf8"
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
