From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxHeaders: 5.12 -> 5.14
Date: Mon, 20 Sep 2021 21:28:12 +0000
Message-ID: <136358.c923328485@nixpkgs.nixlore.dev>
In-Reply-To: <136358@nixpkgs.nixlore.dev>
References: <136358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136358#issuecomment-923328485
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches to (the default) gcc would cause a mass rebuild and need to go through `staging` anyway.  I don't think this PR is controversial, really.  EDIT: I think it's more like almost noone has really looked at it.
