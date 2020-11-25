From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: checkinstall-1.6.2: 1 advisory [7.8]
Date: Wed, 25 Nov 2020 03:31:20 +0000
Message-ID: <99747.c733440804@nixpkgs.nixlore.dev>
In-Reply-To: <99747@nixpkgs.nixlore.dev>
References: <99747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99747#issuecomment-733440804
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugs.launchpad.net/ubuntu/+source/checkinstall/+bug/1861281

Last git log entry in upstream git is:
```
[red@evil:~/projects/checkinstall]$ git log
commit d24a630501a9aba5d53de2dcb3d9aa66edd3fe06 (HEAD -> master, origin/master, origin/HEAD)
Author: Felipe Eduardo Sanchez Diaz Duran <izto@asic-linux.com.mx>
Date:   Wed Apr 26 17:37:50 2017 -0500
  add support for --recommends and --suggests (AKA weak dependencies)
  Patch submitted by Tobias Bengfort <tobias.bengfort@posteo.de>                                                
```
