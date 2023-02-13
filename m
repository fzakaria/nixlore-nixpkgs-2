From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310: 3.10.9 -> 3.10.10; python311: 3.11.1 -> 3.11.2
Date: Mon, 13 Feb 2023 17:12:38 +0000
Message-ID: <215401.c1428330171@nixpkgs.nixlore.dev>
In-Reply-To: <215401@nixpkgs.nixlore.dev>
References: <215401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215401#issuecomment-1428330171
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt this has broken eval

```
error: Function called without required argument "sha256" at /home/qyliss/src/nixpkgs/pkgs/development/interpreters/python/cpython/2.7/default.nix:27
```
