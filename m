From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] profiles/minimal: reduce size
Date: Thu, 07 Jul 2022 14:48:15 +0000
Message-ID: <173661.c1177734052@nixpkgs.nixlore.dev>
In-Reply-To: <173661@nixpkgs.nixlore.dev>
References: <173661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173661#issuecomment-1177734052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 `virtualisation.containers` does not use `nixos/modules/profiles/minimal.nix`.

nspawn/nixos containers, not oci containers.

The last case is https://discourse.nixos.org/t/unable-to-install-paperless-ngx/19962
