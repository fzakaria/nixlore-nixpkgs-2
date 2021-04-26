From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dask: disable network tests
Date: Mon, 26 Apr 2021 23:00:29 +0000
Message-ID: <120764.r645180065@nixpkgs.nixlore.dev>
In-Reply-To: <120764@nixpkgs.nixlore.dev>
References: <120764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120764#pullrequestreview-645180065
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review`` on x86-64-linux (no Mac machine to test networking change)

```
1 package built:
python3Packages.dask
```

Didn't try building downstream packages b/c there's so many.

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
