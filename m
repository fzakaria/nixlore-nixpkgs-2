From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.61.0 -> 1.62.0
Date: Sat, 10 Jul 2021 15:13:19 +0000
Message-ID: <129847.r703508268@nixpkgs.nixlore.dev>
In-Reply-To: <129847@nixpkgs.nixlore.dev>
References: <129847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129847#pullrequestreview-703508268
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/129847#issuecomment-877653296)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-129847]$ ./results/doctl/bin/doctl balance
The subcommands of `doctl balance` retrieve information about your account balance.

Usage:
  doctl balance [command]

[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
