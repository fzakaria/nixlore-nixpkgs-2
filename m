From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpg-tui: 0.4.1 -> 0.5.0
Date: Mon, 14 Jun 2021 07:45:28 +0000
Message-ID: <126791.r682602096@nixpkgs.nixlore.dev>
In-Reply-To: <126791@nixpkgs.nixlore.dev>
References: <126791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126791#pullrequestreview-682602096
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/126791#issuecomment-860461684)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-126791]$ ./results/gpg-tui/bin/gpg-tui -h

 -sdmmh+`  sddddho.   /hmmdy:
 :mms:/dmh  ymd//smm: smm+:+hh:
 +mm`  omm` ymh   mdo yho   yds
 +mm`  ```  ohs   hh+ sho   ```
 +md`/ssss  ohy::+hh: hmy yysyo
 /hh`-/shy` ohhyyyo-  yhs //mms
 /hh`  +hy` ohs       yds   dms
 .yho:/yho  sdy       omd+/smm/
  .+syyo:`  +so        -shdhs-
 `----------` `..... ..  .. `.`
 :ssssssssss- /ydmys dd  dd /m/
                ym`  hd..dd /m/
                oh`  .shhs. :h:

gpg-tui 0.5.0
Orhun Parmaksız <orhunparmaksiz@gmail.com>
Manage your GnuPG keys with ease!
[...]
```
Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
