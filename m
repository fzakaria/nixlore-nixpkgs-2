From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipe: 0.15.3 -> 0.16.4
Date: Sat, 01 Oct 2022 13:40:45 +0000
Message-ID: <193887.c1264368950@nixpkgs.nixlore.dev>
In-Reply-To: <193887@nixpkgs.nixlore.dev>
References: <193887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193887#issuecomment-1264368950
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the hash changed
```
installing
error: hash mismatch in fixed-output derivation '/nix/store/blyfapi20jd4aahvc2s0shv8spqmq6zd-steampipe-0.16.4-go-modules.drv':
         specified: sha256-1E9segDcLqjnk0wqTYBgIQNKHlDCxdnQmADBs17Rcm8=
            got:    sha256-6l3bBxGhdZGIXmdzgF44TGZQqT6gSUHSwOAE2SlgLgg=
error: 1 dependencies of derivation '/nix/store/gpvnmrr49424h3cz5rvrhl8869k08kjc-steampipe-0.16.4.drv' failed to build
```
