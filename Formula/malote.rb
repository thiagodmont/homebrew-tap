# Made by malote's release (scripts/formula.sh in thiagodmont/malote). Don't edit: the next release replaces it.
class Malote < Formula
  desc "Back up Gmail to your computer, encrypted, and search it offline"
  homepage "https://github.com/thiagodmont/malote"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/malote/releases/download/v0.2.0/malote-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "90191b12b9f77520ddc63fd64f71977fae375f0a206efa865e7df83498f155f3"
    end
    on_intel do
      url "https://github.com/thiagodmont/malote/releases/download/v0.2.0/malote-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "134456524eb4e02d55d0610d1c2e6948be775781ee318893203a8b813030329f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/malote/releases/download/v0.2.0/malote-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b5e7e9106a176130e0551194858cf6e084472a33e8961dda8d007fac4fdb410f"
    end
    on_intel do
      url "https://github.com/thiagodmont/malote/releases/download/v0.2.0/malote-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6573b3722616bbe52df349fd944e6c7d3055916f04e3b2c93342aae4a0933ac2"
    end
  end

  def install
    bin.install "malote"
    doc.install "THIRD-PARTY-LICENSES.txt"
  end

  service do
    run [opt_bin/"malote", "sync"]
    run_type :cron
    cron "0 9 * * *"
    run_at_load false
    environment_variables MALOTE_NO_TOUCH_ID: "1"
    log_path var/"log/malote.log"
    error_log_path var/"log/malote.log"
  end

  def caveats
    <<~EOS
      Start with an app password from https://myaccount.google.com/apppasswords
        malote auth login
        malote sync
      On a Mac, to sync every day at 9:00, or when it next wakes up:
        brew services start malote
      Your mail is kept in ~/malote. Uninstalling malote does not remove it.
    EOS
  end

  test do
    assert_equal "malote #{version}", shell_output("#{bin}/malote --version").strip
    ENV["MALOTE_DIR"] = testpath/"mail"
    assert_match "malote auth login", shell_output("#{bin}/malote search invoice 2>&1", 4)
  end
end
