class MeetingsManager < Formula
  desc "Find free slots and send Outlook meeting invites from the terminal"
  homepage "https://github.com/vitalybe/meeting-invite"
  url "https://github.com/vitalybe/meeting-invite/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "d8be4a4f71e2d3c83b3760ac73195e870650e58b89ada4eaed35281fda71cf9d"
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
