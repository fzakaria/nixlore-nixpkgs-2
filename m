From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctop: 0.7.5 -> 0.7.6
Date: Fri, 11 Jun 2021 09:20:29 +0000
Message-ID: <126573.r681627957@nixpkgs.nixlore.dev>
In-Reply-To: <126573@nixpkgs.nixlore.dev>
References: <126573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126573#pullrequestreview-681627957
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/126573#issuecomment-859426322)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-126573]$ ./results/ctop/bin/ctop -v
ctop version 0.7.6, build v0.7.6 go1.16.5
[...]
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
