From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] meson: fix checks on darwin
Date: Fri, 03 Feb 2023 01:18:05 +0000
Message-ID: <214046.c1414582459@nixpkgs.nixlore.dev>
In-Reply-To: <214046@nixpkgs.nixlore.dev>
References: <214046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214046#issuecomment-1414582459
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$  ./maintainers/scripts/rebuild-amount.sh HEAD~1
Estimating rebuild amount by counting changed Hydra jobs (parallel=unset).
  11517 x86_64-darwin
```
And ofborg is happy.
