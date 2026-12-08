class MeetingInvite < Formula
  desc "Find free slots and send Outlook meeting invites from the terminal"
  homepage "https://github.com/vitalybe/meeting-invite"
  url "https://github.com/vitalybe/meeting-invite/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "17c9ab130c4c836d69da8fab1680741e02c9d3eabeeecba9dc9538a5310df67e"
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
