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
      url "https://github.com/ubermuda/boardie/releases/download/v0.16.0/boardie-cli_0.16.0_darwin_arm64.tar.gz"
      sha256 "5a65a24f6b510380aeb3f617f717f51446bbab6e0e705010691de1768f70a3a7"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.16.0/boardie-cli_0.16.0_darwin_amd64.tar.gz"
      sha256 "6b50fa8f80500b65860049b5a91297e6005e1a61cedf5eca362ea15aacd7d390"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/ubermuda/boardie/releases/download/v0.16.0/boardie-cli_0.16.0_linux_arm64.tar.gz"
      sha256 "f757f90c7bfd0b72e62fc238588a97ca3adff8344535b8b91a86d9e9471e8ea1"
    end
    on_intel do
      url "https://github.com/ubermuda/boardie/releases/download/v0.16.0/boardie-cli_0.16.0_linux_amd64.tar.gz"
      sha256 "dd78087d5e55476223a05da69bca71308616132a1fc9bee1bf695b7511dda2a3"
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
