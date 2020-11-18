From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.psycopg2: document pypy incompatibility
Date: Wed, 18 Nov 2020 15:14:27 +0000
Message-ID: <104151.c729745671@nixpkgs.nixlore.dev>
In-Reply-To: <104151@nixpkgs.nixlore.dev>
References: <104151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104151#issuecomment-729745671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the commit https://github.com/NixOS/nixpkgs/commit/e69dd3b9aa497698c8012b71f5d0aa78aa2a60c8 when it was disabled but it does not contain any explanation or links. When you look at the history around it https://github.com/nixos/nixpkgs/commits/e69dd3b9aa49/pkgs/top-level/python-packages.nix, it is probably a mass disable of broken packages.
