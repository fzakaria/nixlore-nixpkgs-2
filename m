From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Sun, 31 Jul 2022 02:13:45 +0000
Message-ID: <181819.c1200332060@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1200332060
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far:

- Update bottles to 2022.7.28-brescia-1
- Update deps to bottles per AUR package and build logs
- Init icoextract for use with bottles
- Init fvs for use with bottles
- Override libadwaita

I still get a bit of laggy in the UI and can not open Core section in preferences, but overall I think it's ready to ship.

Will do a little clean up before.
