From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpgme needs a new maintainer
Date: Thu, 30 Dec 2021 14:15:17 +0000
Message-ID: <129152.c1003048224@nixpkgs.nixlore.dev>
In-Reply-To: <129152@nixpkgs.nixlore.dev>
References: <129152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129152#issuecomment-1003048224
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened this issue because gpgme is an important and security-critical library but such issues are of little use (especially if they're old) so I'll go ahead and close it.

Still an issue though:
```
nix-repl> gpgme.meta.maintainers
[ ]
```
