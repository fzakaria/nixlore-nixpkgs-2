From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mockgen: 1.4.4 -> 1.5.0
Date: Sun, 21 Feb 2021 19:41:46 +0000
Message-ID: <113854.r594873466@nixpkgs.nixlore.dev>
In-Reply-To: <113854@nixpkgs.nixlore.dev>
References: <113854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113854#pullrequestreview-594873466
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113854#issuecomment-782913349)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113854]$ ./results/mockgen/bin/mockgen -h
mockgen has two modes of operation: source and reflect.

Source mode generates mock interfaces from a source file.
[...]     
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
