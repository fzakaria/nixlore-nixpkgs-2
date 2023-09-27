From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Wed, 27 Sep 2023 12:11:25 +0000
Message-ID: <247401.c1737269670@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1737269670
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closest comparison I found and used was
https://hydra.nixos.org/eval/1799570?compare=1799561

I believe this is good to include in the upcoming `staging-next` iteration.  Fixes are welcome independently of merging this (ideally before it hits master).  From my glancing at the list, I think [swift](https://hydra.nixos.org/build/236210473) might be good to fix.
