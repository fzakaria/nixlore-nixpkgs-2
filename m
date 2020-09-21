From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pecan: 1.3.3 -> 1.4.0, fix build; pythonPackages.WSME: fix build
Date: Mon, 21 Sep 2020 17:55:40 +0000
Message-ID: <98391.r492852093@nixpkgs.nixlore.dev>
In-Reply-To: <98391@nixpkgs.nixlore.dev>
References: <98391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98391#pullrequestreview-492852093
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/98391
1 package failed to build:
bareos

8 packages built:
ceph ceph-client libceph python37Packages.WSME python37Packages.pecan python38Packages.WSME python38Packages.pecan samba4Full
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
