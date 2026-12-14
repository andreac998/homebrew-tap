# Homebrew formula template for git-syspec (MIT License - Copyright (c) 2026 Andrea Cozzolino)
# Automatically updated on release via GoReleaser when HOMEBREW_TAP_GITHUB_TOKEN is configured.
class GitSyspec < Formula
  desc "Git-native, language-agnostic CLI extension for syncing canonical specs with code repos (1:N)"
  homepage "https://github.com/andreac998/Git-SySpec"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_darwin_arm64.tar.gz"
      sha256 "bc7d9fcfa3d54c621c75d1ebd110b61799549e18e01349ea40f5bbd5f5f9765c"
    else
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_darwin_amd64.tar.gz"
      sha256 "77e3f9f3a4584ffeea93b9c002afc5effeee8918523f2e0bc868e3cfcc0c878c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_linux_arm64.tar.gz"
      sha256 "bdfd31e540b3ae7f1e8b5518c8330939383bc3c215f6bd2047f5d3b89698e9bd"
    else
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_linux_amd64.tar.gz"
      sha256 "69a7751b8ecbd45c80cd2ce321f487f4b477f7983960ba376d8f9b47a0807e8b"
    end
  end

  def install
    bin.install "git-syspec"
  end

  test do
    output = shell_output("#{bin}/git-syspec version --json")
    assert_match "\"name\": \"git-syspec\"", output
    assert_match "\"version\": \"#{version}\"", output
  end
end
