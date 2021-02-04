From: "lxea" <lxea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: 0.11.0 -> 0.12.0
Date: Thu, 04 Feb 2021 15:46:53 +0000
Message-ID: <111846.c773406407@nixpkgs.nixlore.dev>
In-Reply-To: <111846@nixpkgs.nixlore.dev>
References: <111846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111846#issuecomment-773406407
X-GitHub-Login: lxea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we use buildGoModule for this?

I'm happy to make the change to use `buildGoModule` and I had a version that did use it but i wasnt sure what the preference was after reading https://github.com/NixOS/nixpkgs/issues/84826 so I left it as is.

E: changed to buildGoModule
