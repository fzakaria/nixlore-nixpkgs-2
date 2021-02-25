From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errcheck: 1.5.0 -> 1.6.0
Date: Thu, 25 Feb 2021 09:24:54 +0000
Message-ID: <114334.r598354515@nixpkgs.nixlore.dev>
In-Reply-To: <114334@nixpkgs.nixlore.dev>
References: <114334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114334#pullrequestreview-598354515
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114334#issuecomment-785749195)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114334]$ ./results/errcheck/bin/errcheck -h
Usage of ./results/errcheck/bin/errcheck:
  -abspath
        print absolute paths to files
  -asserts
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
