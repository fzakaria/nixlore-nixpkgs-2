From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freshrss installation is not working
Date: Mon, 26 Dec 2022 18:31:26 +0000
Message-ID: <207728.c1365350995@nixpkgs.nixlore.dev>
In-Reply-To: <207728@nixpkgs.nixlore.dev>
References: <207728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207728#issuecomment-1365350995
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and maybe have a look at: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/freshrss.nix the failure of `freshrss-update.service` is expected if the config is not working.
