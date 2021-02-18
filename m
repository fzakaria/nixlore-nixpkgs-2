From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfsec: 0.38.3 -> 0.38.4
Date: Thu, 18 Feb 2021 19:17:45 +0000
Message-ID: <113617.r593563608@nixpkgs.nixlore.dev>
In-Reply-To: <113617@nixpkgs.nixlore.dev>
References: <113617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113617#pullrequestreview-593563608
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113617#issuecomment-781575448)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113617]$ ./results/tfsec/bin/tfsec -v
0.38.4
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
