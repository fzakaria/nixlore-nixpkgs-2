From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically update nodePackages
Date: Sun, 14 Feb 2021 23:26:39 +0000
Message-ID: <112831.c778860095@nixpkgs.nixlore.dev>
In-Reply-To: <112831@nixpkgs.nixlore.dev>
References: <112831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112831#issuecomment-778860095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One problem i see with this is that if the update of one package fails, the whole PR fails. If there was a way to do it per package, it would be easier to merge the ones that did not fail.

There is no such concept right now and I don't know if it would be doable.

> At the very least we need codeowners for node-packages.nix.

I would suggest myself but I someone or two more wouldn't hurt.
