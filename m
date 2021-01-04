From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] streamlink: 1.5.0 -> 2.0.0, streamlink-twitch-gui-bin: 1.10.0 -> 1.11.0
Date: Mon, 04 Jan 2021 17:06:54 +0000
Message-ID: <108370.c754096812@nixpkgs.nixlore.dev>
In-Reply-To: <108370@nixpkgs.nixlore.dev>
References: <108370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108370#issuecomment-754096812
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108370` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- streamlink
- streamlink-twitch-gui-bin

Tested with ```./results/streamlink/bin/streamlink https://www.youtube.com/watch?v=Wpn9sLNg-6k best --player /run/current-system/sw/bin/mpv```, seems to work great.

But like said above, `streamlink-twitch-gui-bin` doesn't work.
