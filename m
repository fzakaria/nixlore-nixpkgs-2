From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `imports` preprocessing function
Date: Fri, 30 May 2025 07:24:02 +0000
Message-ID: <196584.c2921462616@nixpkgs.nixlore.dev>
In-Reply-To: <196584@nixpkgs.nixlore.dev>
References: <196584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196584#issuecomment-2921462616
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For this reason, I've created an alternative solution in [#197547](https://github.com/NixOS/nixpkgs/pull/197547), which does not allow arbitrary transformations, but rather makes the concept of module "class" (`nixos`, `home-manager`, etc) explicit and also uses that to improve error messages.

With #197547 merged a while ago now, do we keep this issue open or close it now as _enough for now_ ?
