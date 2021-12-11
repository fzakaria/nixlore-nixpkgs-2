From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.colorcet: 2.0.6 -> 3.0.0
Date: Sat, 11 Dec 2021 18:56:46 +0000
Message-ID: <148898.r829555344@nixpkgs.nixlore.dev>
In-Reply-To: <148898@nixpkgs.nixlore.dev>
References: <148898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148898#pullrequestreview-829555344
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

datashader is a false negative

```
https://github.com/NixOS/nixpkgs/pull/148898

2 packages failed to build:
python38Packages.datashader python39Packages.datashader

12 packages built:
python38Packages.colorcet python38Packages.holoviews python38Packages.hvplot python38Packages.intake python38Packages.nbsmoke python38Packages.runway-python python39Packages.colorcet python39Packages.holoviews python39Packages.hvplot python39Packages.intake python39Packages.nbsmoke python39Packages.runway-python
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
