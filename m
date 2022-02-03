From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyshp: 2.1.3 -> 2.2.0
Date: Thu, 03 Feb 2022 18:04:48 +0000
Message-ID: <157992.r872227254@nixpkgs.nixlore.dev>
In-Reply-To: <157992@nixpkgs.nixlore.dev>
References: <157992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157992#pullrequestreview-872227254
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/157992

2 packages marked as broken and skipped:
python310Packages.basemap python39Packages.basemap

1 package failed to build:
python310Packages.cartopy

4 packages built:
python310Packages.pyshp python39Packages.cartopy python39Packages.pyshp visidata
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
