From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dask: ignore flaky test
Date: Tue, 18 Aug 2020 04:50:31 +0000
Message-ID: <95612.r468988540@nixpkgs.nixlore.dev>
In-Reply-To: <95612@nixpkgs.nixlore.dev>
References: <95612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95612#pullrequestreview-468988540
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rationale seems sound.
* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review -p python37Packages.dask -p python38Packages.dask`` (didn't attempt all):

```
2 packages built:
python37Packages.dask python38Packages.dask
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
