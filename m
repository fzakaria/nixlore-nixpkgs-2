From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: 0.11.0 -> 0.12.0
Date: Thu, 04 Feb 2021 20:16:42 +0000
Message-ID: <111846.c773577728@nixpkgs.nixlore.dev>
In-Reply-To: <111846@nixpkgs.nixlore.dev>
References: <111846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111846#issuecomment-773577728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm happy to make the change to use `buildGoModule` and I had a version that did use it but i wasnt sure what the preference was after reading #84826 so I left it as is.

For now we just use buildGoModule because it is easier to use.
