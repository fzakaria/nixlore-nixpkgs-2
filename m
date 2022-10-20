From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Thu, 20 Oct 2022 00:18:45 +0000
Message-ID: <196290.c1284729582@nixpkgs.nixlore.dev>
In-Reply-To: <196290@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#issuecomment-1284729582
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews @winterqt @SuperSandro2000. I've applied any suggestions for improving derivation(s) to `default.nix` (ardour7) only and left ardour6 alone, as it's been suggested to only remove version 6 once 7 stabilizes a bit. I've created an issue to remember to do this and for future context: https://github.com/NixOS/nixpkgs/issues/196841
