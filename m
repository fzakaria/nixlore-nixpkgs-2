From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slides: 0.4.0 -> 0.4.1
Date: Sun, 11 Jul 2021 10:35:52 +0000
Message-ID: <129892.r703572361@nixpkgs.nixlore.dev>
In-Reply-To: <129892@nixpkgs.nixlore.dev>
References: <129892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129892#pullrequestreview-703572361
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/129892#issuecomment-877776350)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-129892]$ ./results/slides/bin/slides report.md
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
