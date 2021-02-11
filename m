From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.msldap: 0.3.24 -> 0.3.25
Date: Thu, 11 Feb 2021 10:59:53 +0000
Message-ID: <112751.r588440321@nixpkgs.nixlore.dev>
In-Reply-To: <112751@nixpkgs.nixlore.dev>
References: <112751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112751#pullrequestreview-588440321
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112751#issuecomment-777363529)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112751/results/python38Packages.msldap/bin]$ ./msldap
usage: msldap [-h] [-v] [-n] url [commands [commands ...]]
msldap: error: the following arguments are required: url, commands
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
