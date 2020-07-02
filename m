From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxHash: 0.7.3 -> 0.7.4
Date: Thu, 02 Jul 2020 17:31:31 +0000
Message-ID: <91886.r441895725@nixpkgs.nixlore.dev>
In-Reply-To: <91886@nixpkgs.nixlore.dev>
References: <91886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91886#pullrequestreview-441895725
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/91886
4 packages failed to build:
hepmc3 python27Packages.hepmc3 python37Packages.hepmc3 python38Packages.hepmc3

19 packages built:
apfelgrid applgrid clickhouse fastnlo hashcat kotatogram-desktop python27Packages.r2pipe python37Packages.r2pipe python38Packages.r2pipe r2-for-cutter radare2 radare2-cutter root root5 tdesktop wifite2 xfitter xxHash yoda-with-root
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
