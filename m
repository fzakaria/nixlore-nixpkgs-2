From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viu: 1.2.1 -> 1.3.0
Date: Sun, 07 Feb 2021 13:15:33 +0000
Message-ID: <112287.r585013696@nixpkgs.nixlore.dev>
In-Reply-To: <112287@nixpkgs.nixlore.dev>
References: <112287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112287#pullrequestreview-585013696
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112287#issuecomment-774669179)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112287-1]$ curl https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos-social-preview.png -o logo.png
...ew/pr-112287-1]$ ./results/viu/bin/viu --height 100 /home/fab/nixpkgs/logo.png
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
