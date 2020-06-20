From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add occ internal option
Date: Sat, 20 Jun 2020 08:04:19 +0000
Message-ID: <91149.c646960713@nixpkgs.nixlore.dev>
In-Reply-To: <91149@nixpkgs.nixlore.dev>
References: <91149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91149#issuecomment-646960713
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I would like to backport it to 20.03 but I'm not sure our backporting policies would allow this... I'm however sure it would not break anything and wouldn't change derivation hashes since this is a "pending" option.
WDYT?
