From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.datatable: 0.10.1 -> 0.11.0, fix build
Date: Sun, 27 Sep 2020 17:14:05 +0000
Message-ID: <98688.r497096178@nixpkgs.nixlore.dev>
In-Reply-To: <98688@nixpkgs.nixlore.dev>
References: <98688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98688#pullrequestreview-497096178
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/98688
1 package failed to build:
python37Packages.optuna

6 packages built:
python37Packages.dask-xgboost python37Packages.datatable python37Packages.xgboost python38Packages.dask-xgboost python38Packages.datatable python38Packages.xgboost
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
