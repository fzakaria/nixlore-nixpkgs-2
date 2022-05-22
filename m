From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: enable parallel build again
Date: Sun, 22 May 2022 11:35:38 +0000
Message-ID: <173981.c1133875933@nixpkgs.nixlore.dev>
In-Reply-To: <173981@nixpkgs.nixlore.dev>
References: <173981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173981#issuecomment-1133875933
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt With all the wine variations `nixpkgs-review` says that this updates 47 packages, so it's still quite a number of rebuilds.

```
47 packages updated:
airwave bottles grapejuice lutris lutris lutris-original pipelight playonlinux q4wine winbox wine wine wine wine wine wine wine wine wine wine wine-wow wine-wow wine-wow wine-wow wine-wow wine-wow wine-wow wine-wow wine-wow wine-wowwayland wine-wowwayland wine64 wine64 wine64 wine64 wine64 wine64 wine64 wine64 wine64 wine64wayland wine64wayland winewayland winewayland winewayland yabridge yabridgectl
```
