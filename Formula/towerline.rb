# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.27.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.27.0/towerline-0.27.0-darwin-arm64.tar.gz"
      sha256 "e49dc0eeeaac23b2066fbeb19495fe9310a06f2e9c42c76af8cfa9de640d541e"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.27.0/towerline-0.27.0-darwin-x64.tar.gz"
      sha256 "e7486baa04cdd4fe4b9c948de9b5a395b65146bdc6c462b9020ff380b1e3c2b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.27.0/towerline-0.27.0-linux-arm64.tar.gz"
      sha256 "c4aab849520978cacb2044e019822a1bf0e9e90abdba1927ca11618d074a64a4"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.27.0/towerline-0.27.0-linux-x64.tar.gz"
      sha256 "0e590c2df262183d1384ff160aa2755a8539ae0260117ed0e3ddb0c2f6bcab13"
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
