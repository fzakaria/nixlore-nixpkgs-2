From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run disabled by default on NixOS 22.05
Date: Tue, 26 Apr 2022 20:41:45 +0000
Message-ID: <170465.c1110229511@nixpkgs.nixlore.dev>
In-Reply-To: <170465@nixpkgs.nixlore.dev>
References: <170465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170465#issuecomment-1110229511
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I think we should just enable flakes and nix-command by default and accept that Nix does not currently have a stable interface.

It's unfortunate for users, but it's an issue that we can't do anything about in nixpkgs, it's for the Nix project to fix.
