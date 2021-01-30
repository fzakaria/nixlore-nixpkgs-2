From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mc: 4.8.25 -> 4.8.26
Date: Sat, 30 Jan 2021 16:49:01 +0000
Message-ID: <111326.r579782532@nixpkgs.nixlore.dev>
In-Reply-To: <111326@nixpkgs.nixlore.dev>
References: <111326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111326#pullrequestreview-579782532
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111326#issuecomment-770242279)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111326]$ ./results/mc/bin/mc -h
Usage:
  mc [OPTION…] [this_dir] [other_panel_dir]


GNU Midnight Commander 4.8.26

[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
