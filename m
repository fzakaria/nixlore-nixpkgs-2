From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: fix internal build version
Date: Sat, 06 Feb 2021 09:10:34 +0000
Message-ID: <112104.r584845123@nixpkgs.nixlore.dev>
In-Reply-To: <112104@nixpkgs.nixlore.dev>
References: <112104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112104#pullrequestreview-584845123
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112104#issuecomment-774430169)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-112104]$ ./results/nebula/bin/nebula -version
Version: 1.3.0
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
