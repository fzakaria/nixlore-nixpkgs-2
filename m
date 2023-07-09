From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add `nixos-rebuild repl`
Date: Sun, 09 Jul 2023 23:55:40 +0000
Message-ID: <242539.r1520995993@nixpkgs.nixlore.dev>
In-Reply-To: <242539@nixpkgs.nixlore.dev>
References: <242539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242539#pullrequestreview-1520995993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels like feature creep to me because it can be shortened to ``nix repl``, ``:lf /etc/nixos`` (or whatever path your config is) and ``nixosConfiguration.$HOSTNAME.``
