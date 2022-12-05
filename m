From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: build with meson
Date: Mon, 05 Dec 2022 07:18:49 +0000
Message-ID: <201379.r1203971978@nixpkgs.nixlore.dev>
In-Reply-To: <201379@nixpkgs.nixlore.dev>
References: <201379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201379#pullrequestreview-1203971978
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 201379` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- anki
- hydrus
- jellyfin-mpv-shim
- mnemosyne
- mpc-qt
- plex-mpv-shim
- sublime-music

  8 packages built:

- ani-cli
- curseradio
- dmlive
- mpv-unwrapped
- python310Packages.mpv
- python39Packages.mpv
- somafm-cli
- ytfzf

@AndersonTorres Now that branch-off has happened, Darwin support is figured out and it's been sitting around for a while with no obvious flaws pointed out, there's nothing to "go to war" about.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
