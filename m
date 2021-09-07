From: "snoord" <snoord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: 0.17.0 -> 0.17.2
Date: Tue, 07 Sep 2021 00:49:24 +0000
Message-ID: <135176.r747458633@nixpkgs.nixlore.dev>
In-Reply-To: <135176@nixpkgs.nixlore.dev>
References: <135176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135176#pullrequestreview-747458633
X-GitHub-Login: snoord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built this successfully with `nix-build -A tanka https://github.com/r-ryantm/nixpkgs/archive/a95f2586dfc82f4812b62ef4ca54f2700fbc7a02.tar.gz`.

```bash
❯ ./result/bin/tk --version
tk version v0.17.2
```

Reviewed-by: snoord <snoord@users.noreply.github.com>
