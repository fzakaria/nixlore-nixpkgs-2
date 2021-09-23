From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubesec: 2.11.3 -> 2.11.4
Date: Thu, 23 Sep 2021 07:52:18 +0000
Message-ID: <139065.r761691450@nixpkgs.nixlore.dev>
In-Reply-To: <139065@nixpkgs.nixlore.dev>
References: <139065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139065#pullrequestreview-761691450
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/139065#issuecomment-925579276)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-139065]$ ./results/kubesec/bin/kubesec 

Validate Kubernetes resource security policies
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
