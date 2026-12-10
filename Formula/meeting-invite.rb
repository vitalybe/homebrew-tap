class MeetingInvite < Formula
  desc "Find free slots and send Outlook meeting invites from the terminal"
  homepage "https://github.com/vitalybe/meeting-invite"
  url "https://github.com/vitalybe/meeting-invite/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "a5978a3497a97d8168970cc85caf231565595b5f49839dcf39789bd683fa11a8"
  license :cannot_represent
  head "https://github.com/vitalybe/meeting-invite.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "meeting-invite", shell_output("#{bin}/meeting-invite --help")
  end
end
