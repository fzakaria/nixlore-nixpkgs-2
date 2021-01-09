From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.crytic-compile: 0.1.9 -> 0.1.12
Date: Sat, 09 Jan 2021 22:49:44 +0000
Message-ID: <108851.r564815915@nixpkgs.nixlore.dev>
In-Reply-To: <108851@nixpkgs.nixlore.dev>
References: <108851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108851#pullrequestreview-564815915
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failling builds require this version, they just need to be updated
```
https://github.com/NixOS/nixpkgs/pull/108851

3 packages failed to build:
python37Packages.slither-analyzer slither-analyzer python39Packages.slither-analyzer

3 packages built:
python37Packages.crytic-compile python38Packages.crytic-compile python39Packages.crytic-compile
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
