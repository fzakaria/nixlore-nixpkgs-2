From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Tue, 27 Jul 2021 18:29:03 +0000
Message-ID: <126141.c887735974@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-887735974
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra will a Nix 2.3.15 release be made soon enough? (before the end of the week)

Or should the patch be applied on 2.3.14 until then?

Given that this is a major blocker and tarnishes experience for new users, I think we should land a fix for this before the end of the week.
