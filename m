From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.venstarcolortouch: 0.13 -> 0.14
Date: Sat, 29 May 2021 21:01:03 +0000
Message-ID: <124861.c850898120@nixpkgs.nixlore.dev>
In-Reply-To: <124861@nixpkgs.nixlore.dev>
References: <124861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124861#issuecomment-850898120
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see this now:
```
  Executing pytestCheckPhase
  ERROR: Tests for component 'venstar' were enabled, but they do not exist!
cannot build derivation '/nix/store/i3h4gkxjs6zy7d02f4fp6cwn880wpl4h-review-shell.drv': 1 dependencies couldn't be built
```
for homeassistant
