From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.26.2 -> 2.27.0
Date: Mon, 08 Jun 2020 20:54:31 +0000
Message-ID: <89355.c640881251@nixpkgs.nixlore.dev>
In-Reply-To: <89355@nixpkgs.nixlore.dev>
References: <89355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89355#issuecomment-640881251
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to produce a doc output

```
make[2]: Leaving directory '/build/git-2.27.0/t'
make[1]: Leaving directory '/build/git-2.27.0/t'
builder for '/nix/store/9zvncryrgji10jwrd5rcmy0hpqjrlwh0-git-2.27.0.drv' failed to produce output path '/nix/store/kx741zr4l8x27sin57r3f33rkwh3ynq1-git-2.27.0-doc'
```
