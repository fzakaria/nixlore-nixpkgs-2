From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pin nixpkgs registry to pkgs.path via nix.settings.registry
Date: Wed, 31 Aug 2022 15:49:03 +0000
Message-ID: <189113.c1233116852@nixpkgs.nixlore.dev>
In-Reply-To: <189113@nixpkgs.nixlore.dev>
References: <189113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189113#issuecomment-1233116852
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, mistakenly thought this piece also goes into the installed system. that'll also obviate the `nixPath` change then since it'll already be set correctly. :)
