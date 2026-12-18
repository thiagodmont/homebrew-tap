# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.15.0/towerline-0.15.0-darwin-arm64.tar.gz"
      sha256 "3728b59f06508d6d132ca645041d824480132524cfea03d2ee970e91d1c435c3"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.15.0/towerline-0.15.0-darwin-x64.tar.gz"
      sha256 "734157ffea81820f85d526bee3a1ba9b5c2fcbe8ef1dfedc433769345aa82f5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.15.0/towerline-0.15.0-linux-arm64.tar.gz"
      sha256 "ee41d0a97a6146d9c910dabeb085b02eed996ba3cd166bdd130d8594c5da5b48"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.15.0/towerline-0.15.0-linux-x64.tar.gz"
      sha256 "fa03a76213dbc63f17e406cdbf6d6dd71b3d0d85b6663b0dfa79084f69be274a"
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
