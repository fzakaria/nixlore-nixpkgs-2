From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpc_cli is missing bash completion
Date: Mon, 24 Jan 2022 04:16:10 +0000
Message-ID: <156332.c1019701582@nixpkgs.nixlore.dev>
In-Reply-To: <156332@nixpkgs.nixlore.dev>
References: <156332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156332#issuecomment-1019701582
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, I am not the maintainer of this package. Nonetheless I will review this.

Second, in Nixpkgs we do "almost" the same: we use a special hook that installs those extra files at the `installPhase`.
Now I need to sleep; please wait a bit more.
