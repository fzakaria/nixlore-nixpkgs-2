From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tflint: 0.31.0 -> 0.32.0
Date: Sat, 11 Sep 2021 18:03:30 +0000
Message-ID: <137404.r751936595@nixpkgs.nixlore.dev>
In-Reply-To: <137404@nixpkgs.nixlore.dev>
References: <137404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137404#pullrequestreview-751936595
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/137404#issuecomment-917447970)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-137404]$ ./results/tflint/bin/tflint -h
Usage:
  tflint [OPTIONS] [FILE or DIR...]

Application Options:
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
