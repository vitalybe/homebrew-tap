class MeetingsManager < Formula
  desc "Find free slots and send Outlook meeting invites from the terminal"
  homepage "https://github.com/vitalybe/meeting-invite"
  url "https://github.com/vitalybe/meeting-invite/archive/refs/tags/v0.7.1.tar.gz"
  sha256 "b884c63d13a54fa220422fb8843d800571f0466a9c0412ead3e6c4b15b52f6a3"
  license :cannot_represent
  head "https://github.com/vitalybe/meeting-invite.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "meetings-manager", shell_output("#{bin}/meetings-manager --help")
  end
end
