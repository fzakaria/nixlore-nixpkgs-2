From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mimir: 2.4.0 -> 2.5.0
Date: Tue, 20 Dec 2022 14:48:30 +0000
Message-ID: <206989.r1224619116@nixpkgs.nixlore.dev>
In-Reply-To: <206989@nixpkgs.nixlore.dev>
References: <206989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206989#pullrequestreview-1224619116
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested binary and it is starting up. Haven't tried special configs.

```
[nix-shell:~/.cache/nixpkgs-review/pr-206989]$ mimir --version
Mimir, version 2.5.0 (branch: unknown, revision: unknown)
  go version:       go1.19.4
  platform:         linux/amd64
```

Reviewed-by: clerie <clerie@users.noreply.github.com>
