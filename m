From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: 2020-11-29 -> 2021-10-20, fix build
Date: Wed, 09 Feb 2022 07:35:26 +0000
Message-ID: <158749.r877027318@nixpkgs.nixlore.dev>
In-Reply-To: <158749@nixpkgs.nixlore.dev>
References: <158749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158749#pullrequestreview-877027318
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/158749#issuecomment-1033433251)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-158749]$ ./results/anbox/bin/anbox 
NAME:
    anbox - anbox

USAGE:
    anbox [command options] [arguments...]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
