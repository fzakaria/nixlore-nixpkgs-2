From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Minimise accidental users of `minimal-bootstrap` package set
Date: Mon, 24 Jul 2023 12:52:14 +0000
Message-ID: <244966.c1647855639@nixpkgs.nixlore.dev>
In-Reply-To: <244966@nixpkgs.nixlore.dev>
References: <244966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244966#issuecomment-1647855639
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not like to just put in `pkgs/stdenv` because I have long wanted to separate "bootstrapping" and "the standard environment" as two independent concepts.
