From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Slither analyzer
Date: Fri, 06 Nov 2020 04:11:18 +0000
Message-ID: <102966.r524844794@nixpkgs.nixlore.dev>
In-Reply-To: <102966@nixpkgs.nixlore.dev>
References: <102966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102966#pullrequestreview-524844794
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/102966
2 packages failed to build:
python37Packages.slither-analyzer slither-analyzer

2 packages built:
python37Packages.crytic-compile python38Packages.crytic-compile
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
