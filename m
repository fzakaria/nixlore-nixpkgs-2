From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/roundcube: fix remote postgresql server
Date: Sun, 23 Apr 2023 16:55:08 +0000
Message-ID: <227782.c1519109609@nixpkgs.nixlore.dev>
In-Reply-To: <227782@nixpkgs.nixlore.dev>
References: <227782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227782#issuecomment-1519109609
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest, to add a warning to the documentation, that only a single line and no comments are supportet. I could also replace file_get_contents with file(..)[0] to only read the first line.

Either is fine by me.
