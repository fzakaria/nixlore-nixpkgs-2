From: "Olical" <Olical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: 0.47.04 -> 0.47.05
Date: Wed, 02 Jun 2021 09:25:10 +0000
Message-ID: <114710.c852863580@nixpkgs.nixlore.dev>
In-Reply-To: <114710@nixpkgs.nixlore.dev>
References: <114710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114710#issuecomment-852863580
X-GitHub-Login: Olical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also attempted this, I listed my findings in the issue https://github.com/NixOS/nixpkgs/issues/112698

And have my changes here: https://github.com/Olical/nixpkgs/tree/dwarf-fortress-0.47.05

I was running into segfaults too but it seems related to audio as far as I can tell? I actually got it to launch if I disabled audio IIRC.
