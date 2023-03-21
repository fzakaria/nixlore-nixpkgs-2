From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Tue, 21 Mar 2023 08:23:36 +0000
Message-ID: <222229.c1477433481@nixpkgs.nixlore.dev>
In-Reply-To: <222229@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#issuecomment-1477433481
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, note that the same thing applies for `cfg.subpixel.rgba` and `10-sub-pixel-$(PREFERRED_SUB_PIXEL_RENDERING).conf`:

Argh, I was scrolling through all the changed files and didn't see that `10-sub-pixel-$(PREFERRED_SUB_PIXEL_RENDERING).conf` is being installed as a default config now
