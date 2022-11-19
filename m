From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metadata-cleaner: 2.2.5 -> 2.2.7
Date: Sat, 19 Nov 2022 08:28:10 +0000
Message-ID: <201804.r1187040678@nixpkgs.nixlore.dev>
In-Reply-To: <201804@nixpkgs.nixlore.dev>
References: <201804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201804#pullrequestreview-1187040678
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/201804#issuecomment-1320833546)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-201804]$ ./results/metadata-cleaner/bin/metadata-cleaner -h
Usage:
  .metadata-cleaner-wrapped [OPTION…]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
