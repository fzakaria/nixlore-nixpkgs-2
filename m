From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Tue, 22 Mar 2022 05:09:34 +0000
Message-ID: <163582.c1074733166@nixpkgs.nixlore.dev>
In-Reply-To: <163582@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#issuecomment-1074733166
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 163582` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- Literate
- diffoscope (diffoscopeMinimal)
- python310Packages.editorconfig
- python310Packages.jsbeautifier
- python39Packages.editorconfig
- python39Packages.jsbeautifier

  26 packages built:

- azure-vhd-utils
- bash-my-aws
- codesearch
- dconf2nix
- gawp
- go-mtpfs
- go-repo-root
- go-upower-notify
- gotags
- i3cat
- jd
- morty
- ps3netsrv
- python310Packages.mutag
- python310Packages.samplerate
- python39Packages.mutag
- python39Packages.samplerate
- rtags
- s3gof3r
- svg2tikz
- ua
- vimPlugins.YouCompleteMe
- vimPlugins.vim-go
- vobsub2srt
- ws
- ycmd
