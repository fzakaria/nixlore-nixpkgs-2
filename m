From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Sat, 08 Oct 2022 22:33:13 +0000
Message-ID: <181764.c1272407639@nixpkgs.nixlore.dev>
In-Reply-To: <181764@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#issuecomment-1272407639
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comparison with trunk-combined looks pretty good. Most failed jobs are unrelated to this effort and most were fixed since the latest evaluation.

https://hydra.nixos.org/eval/1783145?compare=trunk-combined&full=0

I aim to rebase and merge into staging after 2022/10/09 16:00 UTC (in ~17.5 hours) unless anything comes up.
