From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 4.0.1 -> 4.2.1
Date: Sun, 21 Feb 2021 19:32:16 +0000
Message-ID: <113864.r594872693@nixpkgs.nixlore.dev>
In-Reply-To: <113864@nixpkgs.nixlore.dev>
References: <113864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113864#pullrequestreview-594872693
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113864#issuecomment-782912024)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113864]$ ./results/pspg/bin/pspg --version
pspg-4.2.1
with readline (version: 0x0603)
with integrated menu
ncurses version: 6.2, patch: 20200212
[...]     
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
