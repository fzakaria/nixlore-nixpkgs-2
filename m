From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pydantic: 1.8.1 -> 1.8.2, python3Packages.fastapi: 0.65.0 -> 0.65.2
Date: Sat, 26 Jun 2021 08:46:09 +0000
Message-ID: <128133.c868970529@nixpkgs.nixlore.dev>
In-Reply-To: <128133@nixpkgs.nixlore.dev>
References: <128133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128133#issuecomment-868970529
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rlly? That's broken for me on `master` (if I do a `nix-build --check`)

`nix-build -A python3.pkgs.json-logging --check` works for me on master.
