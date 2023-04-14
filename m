From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codon: 0.15.5 -> 0.16.1
Date: Fri, 14 Apr 2023 23:14:07 +0000
Message-ID: <226125.c1509382869@nixpkgs.nixlore.dev>
In-Reply-To: <226125@nixpkgs.nixlore.dev>
References: <226125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226125#issuecomment-1509382869
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15 I got:

```
error: hash mismatch in fixed-output derivation '/nix/store/54vpprgbsig2g0qmmc0h4hnbn5qa5ljk-codon-deps-0.16.0.tar.gz.drv':
         specified: sha256-a1zGSpbMjfQBrcgW/aiIdKX8+uI3p/S9pgZjHe2HtWs=
            got:    sha256-KfemYV42xBAhsPbwTkzdc3GxCVHiWRbyUZORPWxx4vg=
```
