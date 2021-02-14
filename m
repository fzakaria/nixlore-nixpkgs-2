From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tfsec: 0.38.1 -> 0.38.2
Date: Sun, 14 Feb 2021 08:39:19 +0000
Message-ID: <113095.r590025964@nixpkgs.nixlore.dev>
In-Reply-To: <113095@nixpkgs.nixlore.dev>
References: <113095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113095#pullrequestreview-590025964
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113095#issuecomment-778746237)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113095]$ ./results/tfsec/bin/tfsec -v
0.38.2
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
