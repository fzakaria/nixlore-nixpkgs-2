From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpg-tui: 0.5.0 -> 0.6.0
Date: Sat, 26 Jun 2021 06:47:11 +0000
Message-ID: <128149.r693284883@nixpkgs.nixlore.dev>
In-Reply-To: <128149@nixpkgs.nixlore.dev>
References: <128149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128149#pullrequestreview-693284883
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/128149#issuecomment-868957700)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-128149]$ ./results/gpg-tui/bin/gpg-tui -h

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

gpg-tui 0.6.0
Orhun Parmaksız <orhunparmaksiz@gmail.com>
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
