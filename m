From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 1.8.5 -> 1.8.6
Date: Sun, 28 Feb 2021 21:16:33 +0000
Message-ID: <114621.r600306422@nixpkgs.nixlore.dev>
In-Reply-To: <114621@nixpkgs.nixlore.dev>
References: <114621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114621#pullrequestreview-600306422
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114621#issuecomment-787524324)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114621]$ ./results/argocd/bin/argocd version
argocd: v1.8.6+28aea3d
  BuildDate: unknown
  GitCommit: 28aea3dfdede00443b52cc584814d80e8f896200
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
