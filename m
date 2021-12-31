From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.qtconsole: 5.2.1 -> 5.2.2
Date: Fri, 31 Dec 2021 19:21:27 +0000
Message-ID: <152188.r842294579@nixpkgs.nixlore.dev>
In-Reply-To: <152188@nixpkgs.nixlore.dev>
References: <152188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152188#pullrequestreview-842294579
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/152188

4 packages marked as broken and skipped:
cq-editor python38Packages.skein python38Packages.spyder python39Packages.skein

2 packages failed to build:
python38Packages.ansible-kernel python39Packages.ansible-kernel

11 packages built:
ihaskell inkcut inkscape-extensions.inkcut python38Packages.einops python38Packages.jupyter python38Packages.qtconsole python38Packages.vega python39Packages.einops python39Packages.jupyter python39Packages.qtconsole python39Packages.vega
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
