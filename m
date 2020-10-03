From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.texttable: 1.6.2 -> 1.6.3
Date: Sat, 03 Oct 2020 05:49:03 +0000
Message-ID: <99438.r501523326@nixpkgs.nixlore.dev>
In-Reply-To: <99438@nixpkgs.nixlore.dev>
References: <99438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99438#pullrequestreview-501523326
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/99438
2 packages failed to build:
python37Packages.scikit-tda python38Packages.scikit-tda

21 packages built:
arion docker-compose python27Packages.texttable python37Packages.cozy python37Packages.kmapper python37Packages.pyexcel python37Packages.pyexcel-ods python37Packages.pyexcel-xls python37Packages.python-igraph python37Packages.rbtools python37Packages.texttable python38Packages.cozy python38Packages.kmapper python38Packages.pyexcel python38Packages.pyexcel-ods python38Packages.pyexcel-xls python38Packages.python-igraph python38Packages.rbtools python38Packages.texttable theharvester vcsi
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
