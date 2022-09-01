From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: add allowInsecurePackages that defaults to true
Date: Thu, 01 Sep 2022 14:37:32 +0000
Message-ID: <189261.c1234373363@nixpkgs.nixlore.dev>
In-Reply-To: <189261@nixpkgs.nixlore.dev>
References: <189261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189261#issuecomment-1234373363
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very likely not going to fly without involvement of some RFC process. On that topic there is also [RFC 127](https://github.com/NixOS/rfcs/pull/127), which will hopefully replace some of the current systems. Therefore, I would like to wait with any changes (especially to `pkgs/top-level/config.nix`) until that RFC is done.
