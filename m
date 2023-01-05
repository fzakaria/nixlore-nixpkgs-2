From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: 2.0-1169 -> 2.0-1182
Date: Thu, 05 Jan 2023 18:57:57 +0000
Message-ID: <209187.r1237892657@nixpkgs.nixlore.dev>
In-Reply-To: <209187@nixpkgs.nixlore.dev>
References: <209187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209187#pullrequestreview-1237892657
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:lovesegfault/nixpkgs/roon-updates#roon-server
cat result/Appliance/VERSION
200001182
2.0 (build 1182) production
```

Reviewed-by: hugosenari <hugosenari@users.noreply.github.com>
