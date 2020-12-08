From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.llfuse: 1.3.6 -> 1.3.8, fix tests
Date: Tue, 08 Dec 2020 20:26:55 +0000
Message-ID: <106279.r547602299@nixpkgs.nixlore.dev>
In-Reply-To: <106279@nixpkgs.nixlore.dev>
References: <106279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106279#pullrequestreview-547602299
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/106279
1 package failed to build:
s3ql

4 packages built:
borgbackup python37Packages.llfuse python38Packages.llfuse python39Packages.llfuse
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
