From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyre: 1.2.1 -> 1.2.4
Date: Mon, 14 Feb 2022 09:38:41 +0000
Message-ID: <159767.r881371437@nixpkgs.nixlore.dev>
In-Reply-To: <159767@nixpkgs.nixlore.dev>
References: <159767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159767#pullrequestreview-881371437
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/159767#issuecomment-1038863614)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-159767]$ ./results/spyre/bin/spyre 
  ___ ___  __ _________ 
 (_-</ _ \/ // / __/ -_)     version 1.2.4
/___/ .__/\_, /_/  \__/ 
   /_/   /___/               https://github.com/spyre-project/spyre

2022/02/14 10:37:57 This is Spyre version 1.2.4, pid=536381
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
