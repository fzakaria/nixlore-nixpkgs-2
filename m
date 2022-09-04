From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.sanic: 22.3.2 -> 22.6.2
Date: Sun, 04 Sep 2022 22:10:04 +0000
Message-ID: <189268.rc962375657@nixpkgs.nixlore.dev>
In-Reply-To: <189268.patch.3149b6ff316e@nixpkgs.nixlore.dev>
References: <189268@nixpkgs.nixlore.dev> <189268.patch.3149b6ff316e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189268#discussion_r962375657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -20,11 +20,12 @@
>  , uvicorn
>  , uvloop
>  , websockets

Please cleanup the inputs.
