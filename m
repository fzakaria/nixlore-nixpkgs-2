From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: init from python3Packages.binwalk
Date: Wed, 21 Apr 2021 19:43:07 +0000
Message-ID: <120098.r641461256@nixpkgs.nixlore.dev>
In-Reply-To: <120098@nixpkgs.nixlore.dev>
References: <120098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120098#pullrequestreview-641461256
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120098#issuecomment-824309504)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120098]$ ./results/binwalk/bin/binwalk -h

Binwalk v2.2.0
Craig Heffner, ReFirmLabs
https://github.com/ReFirmLabs/binwalk

Usage: binwalk [OPTIONS] [FILE1] [FILE2] [FILE3] ...
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
