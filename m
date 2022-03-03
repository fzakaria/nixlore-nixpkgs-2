From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-02-22
Date: Thu, 03 Mar 2022 12:00:51 +0000
Message-ID: <161366.c1057972348@nixpkgs.nixlore.dev>
In-Reply-To: <161366@nixpkgs.nixlore.dev>
References: <161366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161366#issuecomment-1057972348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see lots of build regressions overall (not merge-able IMO): https://hydra.nixos.org/eval/1746103?compare=1745278
... and not much effort to fix them so far.  I expect the 21.11 equivalent might get merged sooner, though the expat-related issues are shared, for example.
