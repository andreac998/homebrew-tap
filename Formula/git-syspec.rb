# Homebrew formula template for git-syspec (MIT License - Copyright (c) 2026 Andrea Cozzolino)
# Automatically updated on release via GoReleaser when HOMEBREW_TAP_GITHUB_TOKEN is configured.
class GitSyspec < Formula
  desc "Git-native, language-agnostic CLI extension for syncing canonical specs with code repos (1:N)"
  homepage "https://github.com/andreac998/Git-SySpec"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_darwin_arm64.tar.gz"
      sha256 "0297280f12ad2ba62e48aafd24a9ba91f32062011b8baca29bc68a486a75af2c"
    else
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_darwin_amd64.tar.gz"
      sha256 "3611adab8c23f16e3a49c183d424429547ce38f6fe3c54bb4027ebe635a2d7af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_linux_arm64.tar.gz"
      sha256 "9788c6d4a39e602dff7ecd234c45117d8f75a37acc3a9f9030c5332e82f00ccb"
    else
      url "https://github.com/andreac998/Git-SySpec/releases/download/v#{version}/git-syspec_#{version}_linux_amd64.tar.gz"
      sha256 "3ad7bd8db616fdfd67da6cd9591abd232f81a5658d4952060d0567d099d206bb"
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
