# Pre-release channel, maintained by hand (GoReleaser skips the tap for
# pre-releases). Install: brew install stevegeek/tap/lever@beta
cask "lever@beta" do
  version "1.0.0-beta.13"

  on_macos do
    on_arm do
      sha256 "837b7140edf1adaffa8bc27300564b3616d3769a01f42fb93425836b1324641f"
      url "https://github.com/stevegeek/lever/releases/download/v#{version}/lever_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "9e0b1f9b1dc9f69e905a198aef9b05d5a016ce9e2df20bf71430395f851aa367"
      url "https://github.com/stevegeek/lever/releases/download/v#{version}/lever_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "51ee01c0e2655b5e8dc8bf21b8c732bf8e5f221e537e34129d1cc06209c20cfe"
      url "https://github.com/stevegeek/lever/releases/download/v#{version}/lever_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "492b6059fbd03945f4846d92c407ecb4c535544fb9fa24ffee087614abe44ef2"
      url "https://github.com/stevegeek/lever/releases/download/v#{version}/lever_#{version}_linux_amd64.tar.gz"
    end
  end

  name "lever"
  desc "Jailed multi-agent orchestration for Claude Code"
  homepage "https://lever.diaconou.com"

  conflicts_with cask: "lever"

  livecheck do
    skip "Auto-generated on release."
  end

  binary "lever"
  binary "lever-tool-github"
  binary "lever-tool-whisper"
  binary "lever-tool-tts"

  postflight do
    if OS.mac?
      %w[lever lever-tool-github lever-tool-whisper lever-tool-tts].each do |bin|
        system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/#{bin}"]
      end
    end
  end

  # No zap stanza required

  caveats <<~EOS
    lever starts broker tools with PATH=/usr/local/bin:/usr/bin:/bin, not
    your shell PATH. Where Homebrew's bin directory is not on it (Apple
    Silicon, Linux), name each tool by absolute path in lever.yaml, e.g.
      command: [/opt/homebrew/bin/lever-tool-github, ...]
  EOS
end
