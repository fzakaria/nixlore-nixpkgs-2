From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar: 2.0.5 -> 2.0.6
Date: Wed, 25 May 2022 12:10:14 +0000
Message-ID: <174476.c1137161663@nixpkgs.nixlore.dev>
In-Reply-To: <174476@nixpkgs.nixlore.dev>
References: <174476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174476#issuecomment-1137161663
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 174476` on `aarch64-linux`:
```
1 package marked as broken and skipped:
springLobby

1 package failed to build:
python310Packages.libtorrent-rasterbar

5 packages built:
btfs libtorrent-rasterbar python39Packages.libtorrent-rasterbar qbittorrent qbittorrent-nox
```

Result of `nixpkgs-review pr 174476` on `x86_64-linux`:

```
2 packages failed to build:
python310Packages.libtorrent-rasterbar springLobby

5 packages built:
btfs libtorrent-rasterbar python39Packages.libtorrent-rasterbar qbittorrent qbittorrent-nox
```
