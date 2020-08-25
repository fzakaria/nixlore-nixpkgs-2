From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mario: init at version 0.0.155
Date: Tue, 25 Aug 2020 12:26:06 +0000
Message-ID: <90695.c679993197@nixpkgs.nixlore.dev>
In-Reply-To: <90695@nixpkgs.nixlore.dev>
References: <90695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90695#issuecomment-679993197
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-instantiate -A mario
error: --- EvalError ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix-instantiate
in file: /home/freddy/Code/libraries/nixpkgs_2/pkgs/development/interpreters/python/mk-python-derivation.nix (31:13)

attribute 'pname' missing
(use '--show-trace' to show detailed location information)
```
