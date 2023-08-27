From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_ffmpeg:_ffmpeg=5F5_=E2=86=92_ffmpeg?= =?utf-8?q?=5F6?=
Date: Sun, 27 Aug 2023 15:23:40 +0000
Message-ID: <251494.c1694695084@nixpkgs.nixlore.dev>
In-Reply-To: <251494@nixpkgs.nixlore.dev>
References: <251494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251494#issuecomment-1694695084
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I doubt very many packages depending on ffmpeg_4 would work with ffmpeg_6 because they depend on interfaces that were deprecated/removed in ffmpeg_5.
>
> It's good to get an idea on how much breakage this would cause though. I'd like to either have someone with a powerful builder (@RaitoBezarius, wanna rip some epyc threads?) run nixpkgs-review on this or, alternatively, get a hydra eval built.

I'm running the npr for you <3.
