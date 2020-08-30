From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.qtconsole: 4.7.5 -> 4.7.6
Date: Sun, 30 Aug 2020 16:46:58 +0000
Message-ID: <96528.r478218155@nixpkgs.nixlore.dev>
In-Reply-To: <96528@nixpkgs.nixlore.dev>
References: <96528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96528#pullrequestreview-478218155
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/96528
4 packages failed to build:
python37Packages.skein python37Packages.spyder python38Packages.skein spyder

15 packages built:
cq-editor ihaskell inkcut python27Packages.jupyter python27Packages.qtconsole python37Packages.ansible-kernel python37Packages.jupyter python37Packages.qtconsole python37Packages.spyder_3 python37Packages.vega python38Packages.ansible-kernel python38Packages.jupyter python38Packages.qtconsole python38Packages.spyder_3 python38Packages.vega
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
