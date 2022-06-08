From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bisected Regression: Bismuth Broken
Date: Wed, 08 Jun 2022 16:38:12 +0000
Message-ID: <171318.c1150145567@nixpkgs.nixlore.dev>
In-Reply-To: <171318@nixpkgs.nixlore.dev>
References: <171318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171318#issuecomment-1150145567
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't quite so nuclear about it, but I'm sure you could dial it in further than the specific bits I trashed to get back on track:
- `~/.cache/ksplash`
- `~/.cache/ksplashqml`
- `~/.cache/kwin`
- `~/.cache/kwin_rules_diag`
- `~/.cache/plasmashell`
- `~/.cache/plasmawindowed`
