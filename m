From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.bitarray: 1.2.2 -> 1.3.0
Date: Fri, 10 Jul 2020 11:51:09 +0000
Message-ID: <92840.r446339210@nixpkgs.nixlore.dev>
In-Reply-To: <92840@nixpkgs.nixlore.dev>
References: <92840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92840#pullrequestreview-446339210
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review``

Broken packages are broken on master, should be fixed by #92651 
```
https://github.com/NixOS/nixpkgs/pull/92840
2 packages failed to build:
glasgow python37Packages.glasgow

3 packages built:
python27Packages.bitarray python37Packages.bitarray python38Packages.bitarray
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
