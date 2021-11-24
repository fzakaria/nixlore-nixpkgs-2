From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datatable: fix for non-x86
Date: Wed, 24 Nov 2021 16:34:27 +0000
Message-ID: <147201.r815149545@nixpkgs.nixlore.dev>
In-Reply-To: <147201@nixpkgs.nixlore.dev>
References: <147201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147201#pullrequestreview-815149545
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 147201 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  4 packages marked as broken and skipped:

- python38Packages.dask-xgboost
- python38Packages.optuna
- python39Packages.dask-xgboost
- python39Packages.optuna    4 packages built:

- python38Packages.datatable
- python38Packages.xgboost
- python39Packages.datatable
- python39Packages.xgboost

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
