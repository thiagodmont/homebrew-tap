# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.28.0/towerline-0.28.0-darwin-arm64.tar.gz"
      sha256 "b5888c13a9151e591d39167d98362597a804152283d379f6c617ba2f8b2de2ef"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.28.0/towerline-0.28.0-darwin-x64.tar.gz"
      sha256 "51f570dbc8b58df2b161289449acc314db27162c426e3a749aab500ccdf3282b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.28.0/towerline-0.28.0-linux-arm64.tar.gz"
      sha256 "e3a36502bad8d36afcd14b5ad16ddee946e55052e1b7dc2974b932c8b6b11661"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.28.0/towerline-0.28.0-linux-x64.tar.gz"
      sha256 "dc98cb2528290ed41c69b9c98d43ba7d304fbb4101cf59fae536c5fd26007338"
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
