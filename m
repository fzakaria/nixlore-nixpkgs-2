From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tenacity: 8.2.1 -> 8.2.2
Date: Sat, 29 Apr 2023 16:23:26 +0000
Message-ID: <227754.c1528823446@nixpkgs.nixlore.dev>
In-Reply-To: <227754@nixpkgs.nixlore.dev>
References: <227754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227754#issuecomment-1528823446
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4 packages built:
dbx dbx.dist python3Packages.tenacity python3Packages.tenacity.dist

Result of `nixpkgs-review pr 227754` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- dbx
- dbx.dist (dbx.dist.dist)
- python3Packages.tenacity
- python3Packages.tenacity.dist (python3Packages.tenacity.dist.dist)
```
[nix-shell:~/.cache/nixpkgs-review/pr-227754-5]$ dbx --version
[dbx][2023-04-29 18:23:59.801] 🧱 Databricks eXtensions aka dbx, version ~> 0.8.11
```
LGTM
