From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next: 21.11 iteration 9 - 2022-04-07
Date: Sat, 09 Apr 2022 06:48:21 +0000
Message-ID: <167647.c1093752186@nixpkgs.nixlore.dev>
In-Reply-To: <167647@nixpkgs.nixlore.dev>
References: <167647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167647#issuecomment-1093752186
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks quite good to me, though thousands of darwin builds are still queued: https://hydra.nixos.org/eval/1754231?compare=1753408#tabs-now-fail

In particular, this fixes known regressions of the recent zlib update.
