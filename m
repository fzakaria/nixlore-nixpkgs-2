From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-version: print the booted generation
Date: Sun, 19 Dec 2021 17:10:37 +0000
Message-ID: <151343.c997427324@nixpkgs.nixlore.dev>
In-Reply-To: <151343@nixpkgs.nixlore.dev>
References: <151343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151343#issuecomment-997427324
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would it make sense to also print a notice from switch-to-configuration if the booted system is older than some (configurable?) age limit? perhaps predicated on something like "kernel (major) version changed"
