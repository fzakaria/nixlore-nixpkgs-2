From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httm: 0.10.9 -> 0.10.10
Date: Mon, 23 May 2022 19:46:56 +0000
Message-ID: <174136.r982272143@nixpkgs.nixlore.dev>
In-Reply-To: <174136@nixpkgs.nixlore.dev>
References: <174136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174136#pullrequestreview-982272143
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/174136#issuecomment-1135073324)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-174136]$ ./results/httm/bin/httm 
Error: httm could not find any valid ZFS datasets on the system.
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
