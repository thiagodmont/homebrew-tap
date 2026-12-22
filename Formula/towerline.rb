# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.24.0/towerline-0.24.0-darwin-arm64.tar.gz"
      sha256 "769ff0fdfa4a9f35427ab576abfe7f68040e98c2c341926c4745859c87c15a9a"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.24.0/towerline-0.24.0-darwin-x64.tar.gz"
      sha256 "b498a9fa463ca68bfcc388087fbb054084cd385dcd1fcf505c9a40ab2868e926"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.24.0/towerline-0.24.0-linux-arm64.tar.gz"
      sha256 "89cc7773c6ad034d837107fb8687bae9454f11e21b1499baf3b328909621cca5"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.24.0/towerline-0.24.0-linux-x64.tar.gz"
      sha256 "772d6240c90e110c827773ee45421d6bf21f59f6381224593b795f170e94391c"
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
