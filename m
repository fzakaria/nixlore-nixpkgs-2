From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable BPF_UNPRIV_DEFAULT_OFF in 5.15
Date: Mon, 21 Mar 2022 14:08:53 +0000
Message-ID: <165043.c1073943944@nixpkgs.nixlore.dev>
In-Reply-To: <165043@nixpkgs.nixlore.dev>
References: <165043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165043#issuecomment-1073943944
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sure. But even then 5.15-rc4 comes before and should therefore be a part of 5.15.
```
commit 9e1ff307c779ce1f0f810c7ecce3d95bbae40896 (tag: v5.15-rc4)
Author: Linus Torvalds <torvalds@linux-foundation.org>
Date:   Sun Oct 3 14:08:47 2021 -0700

    Linux 5.15-rc4
```
```
commit 8bb7eca972ad531c9b149c0a51ab43a417385813 (tag: v5.15)
Author: Linus Torvalds <torvalds@linux-foundation.org>
Date:   Sun Oct 31 13:53:10 2021 -0700

    Linux 5.15
```
