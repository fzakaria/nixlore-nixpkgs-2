From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: Noto Mono -> Noto Sans Mono
Date: Tue, 07 Jul 2020 17:08:30 +0000
Message-ID: <92593.c655001490@nixpkgs.nixlore.dev>
In-Reply-To: <92593@nixpkgs.nixlore.dev>
References: <92593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92593#issuecomment-655001490
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes it would, but the new defaults are only applied after restarting plasma.
> It also shouldn't really cause any problems, since Noto Sans Mono is only meant as a fallback for characters that are unsupported by Hack, which comes first in 'fonts.fontconfig.defaultFonts.monospace', so this wouldn't make a difference for most text.

Sounds good to me :+1:
