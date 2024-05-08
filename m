From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynetbox: add "packaging" as dep
Date: Wed, 08 May 2024 14:29:53 +0000
Message-ID: <255951.c2100723104@nixpkgs.nixlore.dev>
In-Reply-To: <255951@nixpkgs.nixlore.dev>
References: <255951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255951#issuecomment-2100723104
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies that this sat for so long.
https://github.com/netbox-community/pynetbox/pull/564/files removes the need for setuptools, can we remove that from the PR? (packaging is still needed, even on linux.)
