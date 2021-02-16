From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clair: 4.0.0 -> 4.0.1
Date: Tue, 16 Feb 2021 06:54:55 +0000
Message-ID: <113256.r590925933@nixpkgs.nixlore.dev>
In-Reply-To: <113256@nixpkgs.nixlore.dev>
References: <113256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113256#pullrequestreview-590925933
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113256#issuecomment-779626981)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113256]$ ./results/clair/bin/clair
2021/02/16 07:54:00 must provide a -conf flag or set "CLAIR_CONF" in the environment
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
