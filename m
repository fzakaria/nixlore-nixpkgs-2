From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 4.2 -> 4.4
Date: Sat, 30 Jan 2021 17:13:33 +0000
Message-ID: <111236.r579784380@nixpkgs.nixlore.dev>
In-Reply-To: <111236@nixpkgs.nixlore.dev>
References: <111236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111236#pullrequestreview-579784380
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111236#issuecomment-770245372)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111236]$ ./results/gnucash/bin/gnucash -v
GnuCash 4.4
Build ID: 4.4+(2020-12-28)
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
