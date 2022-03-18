From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcio: 0.1.1 -> 0.2.0
Date: Fri, 18 Mar 2022 09:21:31 +0000
Message-ID: <164442.r914116461@nixpkgs.nixlore.dev>
In-Reply-To: <164442@nixpkgs.nixlore.dev>
References: <164442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164442#pullrequestreview-914116461
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/164442#issuecomment-1072223916)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-164442]$ ./results/fulcio/bin/fulcio version
GitVersion:    v0.2.0
GitCommit:     57f93d2ced695f2b475996d6c5f5a1b7b71b4446
GitTreeState:  clean
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
