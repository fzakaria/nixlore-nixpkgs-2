From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 4.6.4 -> 4.6.5
Date: Sun, 28 Feb 2021 13:31:48 +0000
Message-ID: <114654.r600258823@nixpkgs.nixlore.dev>
In-Reply-To: <114654@nixpkgs.nixlore.dev>
References: <114654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114654#pullrequestreview-600258823
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114654#issuecomment-787451510)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114654]$ ./results/gdu/bin/gdu -v
Version:         development
```

Update itself looks good to me and UI works. 

Version is no longer shown, will be addressed with #113304

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
