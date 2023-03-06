From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: provide better version information
Date: Mon, 06 Mar 2023 17:26:28 +0000
Message-ID: <215829.c1456581380@nixpkgs.nixlore.dev>
In-Reply-To: <215829@nixpkgs.nixlore.dev>
References: <215829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215829#issuecomment-1456581380
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 215829` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- godot_4
```
error: hash mismatch in fixed-output derivation '/nix/store/g0msjrfh7xlrxymfg1qx6s5mq7q8w16s-source.drv':
         specified: sha256-garHhEcmAkSeCmqesA4hDs9W80t+NX5X4b6QsucUEBk=
            got:    sha256-YAEUpUc4u0Zqh3ZvDEa7x6bLmTNc3pgDj3Z4ynYWq94=
```
