From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.kazoo: 2.7.0 -> 2.8.0
Date: Thu, 16 Jul 2020 01:13:13 +0000
Message-ID: <93096.r449442427@nixpkgs.nixlore.dev>
In-Reply-To: <93096@nixpkgs.nixlore.dev>
References: <93096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93096#pullrequestreview-449442427
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/93096
3 packages marked as broken and skipped:
python27Packages.zake python37Packages.zake python38Packages.zake

1 package failed to build:
patroni

4 packages built:
python27Packages.kazoo python37Packages.kazoo python38Packages.kazoo zk-shell
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
