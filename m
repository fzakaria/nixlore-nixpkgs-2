From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: Nushell configuration
Date: Thu, 05 Dec 2024 13:48:36 +0000
Message-ID: <193880.c2520378770@nixpkgs.nixlore.dev>
In-Reply-To: <193880@nixpkgs.nixlore.dev>
References: <193880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-2520378770
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on bringing support for loading environment scripts meant for bash into nushell.
more information about that here: https://github.com/nix-community/home-manager/issues/4313

But currently progress is stalled because https://github.com/NixOS/nixpkgs/pull/358950 is not getting merged due to ofborg not finishing darwin checks for more than 9 days: https://github.com/NixOS/nixpkgs/pull/358950/checks?check_run_id=33519605117.
