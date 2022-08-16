From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: 0.6.1 -> 0.6.3
Date: Tue, 16 Aug 2022 12:29:06 +0000
Message-ID: <186550.c1216569980@nixpkgs.nixlore.dev>
In-Reply-To: <186550@nixpkgs.nixlore.dev>
References: <186550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186550#issuecomment-1216569980
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken, I'll investigate and open a PR.
```
╰─λ swaync --help

(swaync:6397): GLib-GIO-ERROR **: 09:24:27.738: Settings schema 'org.erikreider.swaync' is not installed
fish: Job 1, 'swaync --help' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
