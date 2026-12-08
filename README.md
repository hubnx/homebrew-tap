# Hub Nexus's Homebrew tap

hubnx Write, the free Markdown editor for the desktop that publishes to Hub Nexus:

    brew tap hubnx/tap && brew trust hubnx/tap && brew install --cask hubnx/tap/hubnx-write

hubnx Music, free full songs with vocals made on your own Mac (Apple chip), open source:

    brew tap hubnx/tap && brew trust hubnx/tap && brew install --cask hubnx/tap/hubnx-music

Homebrew 7 loads nothing from a tap you have not trusted, so the middle step
is part of the command. Each release of Write updates `Casks/hubnx-write.rb`
(version and checksum) from the release's files; the app updates itself after
that, so Homebrew only installs. About Write: https://www.hubnx.com/apps
