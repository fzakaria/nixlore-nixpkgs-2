From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: drop
Date: Mon, 25 Apr 2022 11:51:41 +0000
Message-ID: <170035.c1108472314@nixpkgs.nixlore.dev>
In-Reply-To: <170035@nixpkgs.nixlore.dev>
References: <170035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170035#issuecomment-1108472314
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The package still builds

It doesn't. Try `nix-build -A python310.pkgs.mailman`.
