From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libplacebo: 4.192.0 -> 4.192.1
Date: Fri, 04 Feb 2022 22:35:00 +0000
Message-ID: <158170.c1030404248@nixpkgs.nixlore.dev>
In-Reply-To: <158170@nixpkgs.nixlore.dev>
References: <158170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158170#issuecomment-1030404248
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
25 packages updated:
anki ankisyncd celluloid curseradio haruna jellyfin-media-player jellyfin-mpv-shim jftui libplacebo (4.192.0 → 4.192.1) minitube mnemosyne mpc-qt mpv mpv-mpris mpv-with-scripts plex-media-player plex-mpv-shim python3.10-mpv python3.9-hydrus python3.9-mpv qimgv somafm-cli stremio-shell sublime-music ytfzf

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/michael/.cache/nixpkgs-review/rev-d1917be953ec1c674c0c38dcc93d432384a10af4/build.nix
25 packages built:
anki ankisyncd celluloid curseradio haruna hydrus jellyfin-media-player jellyfin-mpv-shim jftui libplacebo minitube mnemosyne mpc-qt mpv mpv-unwrapped mpvScripts.mpris plex-media-player plex-mpv-shim python310Packages.mpv python39Packages.mpv qimgv somafm-cli stremio sublime-music ytfzf
```
