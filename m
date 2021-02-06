From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfsec: 0.37.1 -> 0.37.3
Date: Sat, 06 Feb 2021 23:13:19 +0000
Message-ID: <112220.r584925981@nixpkgs.nixlore.dev>
In-Reply-To: <112220@nixpkgs.nixlore.dev>
References: <112220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112220#pullrequestreview-584925981
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112220#issuecomment-774557582)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-112220]$ ./results/tfsec/bin/tfsec -v
0.37.3
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
