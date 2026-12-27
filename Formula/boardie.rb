class Boardie < Formula
  desc "Command-line tool for Boardie, a self-hosted kanban board"
  homepage "https://github.com/ubermuda/boardie"
  license "AGPL-3.0-or-later"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.17.1/boardie-cli_0.17.1_darwin_arm64.tar.gz"
      sha256 "4206ee42812aafe7ba578f2d80dcaad87adcfceed5d394c819deb583cf8b4abb"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.17.1/boardie-cli_0.17.1_darwin_amd64.tar.gz"
      sha256 "e0510b5732928c85758d58e559bea46bea8d112c1a03301497efb5a2c533ee9f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.17.1/boardie-cli_0.17.1_linux_arm64.tar.gz"
      sha256 "c757420a84180ef885cf7ecbf550fad53782ebd7b5b91d0fb84e80de7cafc603"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.17.1/boardie-cli_0.17.1_linux_amd64.tar.gz"
      sha256 "bf3c6dcd35ba443d091a18f1204f88d909a4d56c0519263f2714477245c773ae"
    end
  end

  def install
    bin.install "boardie"
    generate_completions_from_executable(bin/"boardie", shell_parameter_format: :cobra)
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/boardie --version")
  end
end
