class Localdev < Formula
  desc "Local development tool for Kubernetes environments"
  homepage "https://github.com/pypestream/homebrew-tap"
  version "v1.1.15"

  if Hardware::CPU.arm?
    url "https://fs.internal.admin.pype.tech/releases/download/v1.1.15/localdev-darwin-arm64"
    sha256 "600f6aca73b89b2601bb04848e6718f4e0edfef11c9d4129f836644c852f83fa"
  else
    url "https://fs.internal.admin.pype.tech/releases/download/v1.1.15/localdev-darwin-amd64"
    sha256 "d007c16ebb30e65eae9cec2c772d817d9d4dac6016da368660b1f9ceefafa8b1"
  end

  def pre_install
    # Check VPN connectivity before installation
    system "curl", "-f", "--connect-timeout", "3", "https://fs.internal.admin.pype.tech/health"
    if $?.exitstatus != 0
      puts "Error: Unable to reach internal network. Please connect to VPN first."
      puts "Installation aborted."
      exit 1
    end
  end

  def pre_upgrade
    # Check VPN connectivity before upgrade
    system "curl", "-f", "--connect-timeout", "3", "https://fs.internal.admin.pype.tech/health"
    if $?.exitstatus != 0
      puts "Warning: Unable to reach internal network. Skipping localdev upgrade."
      puts "Please connect to VPN and run 'brew upgrade localdev' manually."
      exit 0
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "localdev-darwin-arm64" => "localdev"
    else
      bin.install "localdev-darwin-amd64" => "localdev"
    end
  end

  test do
    system "#{bin}/localdev", "--version"
  end
end
