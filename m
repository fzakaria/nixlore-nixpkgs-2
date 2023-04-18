From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unicode character insertion broken with ibus input method
Date: Tue, 18 Apr 2023 22:59:23 +0000
Message-ID: <226526.c1513888515@nixpkgs.nixlore.dev>
In-Reply-To: <226526@nixpkgs.nixlore.dev>
References: <226526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226526#issuecomment-1513888515
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebasing #218120 on top of our current system version (9a60b3eef1a0ccb4e3459eba1814bae91d07134e) and applying the commit referenced in the upstream issue (https://github.com/ibus/ibus/commit/7c8abbe89403c2fcb08e3fda42049a97187e53ab) fixes both problems here.
