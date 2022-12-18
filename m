From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add realmImportsDirectory config
Date: Sun, 18 Dec 2022 17:57:33 +0000
Message-ID: <206729.c1356845253@nixpkgs.nixlore.dev>
In-Reply-To: <206729@nixpkgs.nixlore.dev>
References: <206729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206729#issuecomment-1356845253
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready for review. I have tested this out locally.

When the realm configuration files are large I'm seeing an error but this seems to be this related to this issue https://github.com/keycloak/keycloak/issues/14733 but is not an issue with this specific PR.
