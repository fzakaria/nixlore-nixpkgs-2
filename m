From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.12.1 -> 0.13.0
Date: Thu, 03 Jun 2021 07:33:18 +0000
Message-ID: <125384.r674964383@nixpkgs.nixlore.dev>
In-Reply-To: <125384@nixpkgs.nixlore.dev>
References: <125384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125384#pullrequestreview-674964383
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/125384#issuecomment-853647770)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-125384]$ ./results/grype/bin/grype 
Error: 
Usage:
  grype [IMAGE] [flags]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
